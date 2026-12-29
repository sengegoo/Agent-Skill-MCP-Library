#!/usr/bin/env bash
# Agent Skill & MCP Library subscription updater — three-way merge.
# Usage: bash scripts/subscribe.sh [target-dir]
#
# Merge contract (subscriber data always wins, never forced):
#   upstream new/updated files      -> arrive
#   subscriber added files          -> kept, never overwritten
#   subscriber edited tracked files -> kept (upstream copy backed up)
#   subscriber deleted files        -> stay deleted (tombstone, not resurrected)
#   upstream deleted a file the subscriber edited -> subscriber copy kept
#   path collision (subscriber file vs new upstream file)
#                                   -> subscriber copy kept, upstream backed up
# Every update writes .subscription-merge-report.json and a timestamped
# backup under .subscription-backup/ before touching the tree.
set -euo pipefail
REPO="${ASL_SUBSCRIBE_REPO:-https://github.com/sengegoo/Agent-Skill-MCP-Library.git}"
DIR="${1:-$HOME/Agent-Skill-MCP-Library}"
if [ ! -d "$DIR/.git" ]; then
  git clone "$REPO" "$DIR"
  echo "Skills library installed at $DIR"
  echo "Reference index only: see $DIR/SKILL.md for the authority model (user directs use)."
  exit 0
fi
# Origin verification: never pull from a directory whose remote was
# repointed elsewhere (supply-chain guard).
ORIGIN="$(git -C "$DIR" remote get-url origin 2>/dev/null || true)"
case "$ORIGIN" in
  "$REPO"|"https://github.com/sengegoo/Agent-Skill-MCP-Library"|"git@github.com:sengegoo/Agent-Skill-MCP-Library.git"|"https://github.com/sengegoo/Agent-Skills-Library.git"|"https://github.com/sengegoo/Agent-Skills-Library"|"git@github.com:sengegoo/Agent-Skills-Library.git")
    ;;
  *)
    echo "refusing to pull: $DIR origin is '$ORIGIN', expected $REPO" >&2
    exit 2
    ;;
esac
python3 - "$DIR" <<'PY'
import json, os, shutil, subprocess, sys, time
from pathlib import Path

root = Path(sys.argv[1]).resolve()
EXCLUDE = (".subscription-backup/", ".subscription-merge-report.json",
           ".subscription-tombstones")

def git(*a, check=True):
    r = subprocess.run(["git", "-C", str(root), *a],
                       capture_output=True, text=True)
    if check and r.returncode:
        raise SystemExit(f"git {' '.join(a)} failed: {r.stderr.strip()}")
    return r.stdout

git("fetch", "--quiet", "origin")
branch = git("symbolic-ref", "--quiet", "--short",
             "refs/remotes/origin/HEAD", check=False).strip()
branch = branch.split("/", 1)[1] if "/" in branch else "main"
upstream = f"origin/{branch}"
base = git("rev-parse", "HEAD").strip()
target = git("rev-parse", upstream).strip()
upstream_files = set(git("ls-tree", "-r", "--name-only", upstream).splitlines())

# --- collect subscriber state (the third side of the merge) ---
status = git("status", "--porcelain=v1", "-z", "--untracked-files=all")
modified, deleted, added = [], [], []
for entry in status.split("\0"):
    if len(entry) < 4:
        continue
    code, path = entry[:2], entry[3:]
    if " -> " in path:
        path = path.split(" -> ", 1)[1]
    if path.startswith(EXCLUDE):
        continue
    if code == "??" or "A" in code:
        added.append(path)
    elif "D" in code:
        deleted.append(path)
    else:
        modified.append(path)

tomb_path = root / ".subscription-tombstones"
tombstones = set()
if tomb_path.exists():
    tombstones = {l.strip() for l in tomb_path.read_text().splitlines() if l.strip()}
# A recreated file cancels its tombstone; a fresh deletion adds one.
tombstones = {t for t in tombstones if not (root / t).exists()}
tombstones |= set(deleted)

stamp = time.strftime("%Y%m%dT%H%M%S", time.gmtime())
backup = root / ".subscription-backup" / stamp
report = {"base": base, "upstream": target, "keptAdded": added,
          "keptModified": modified, "keptDeleted": sorted(tombstones),
          "collisions": [], "upstreamArrived": base != target}

if base == target and not (modified or deleted or added):
    print("Skills library already up to date; subscriber files untouched.")
    raise SystemExit(0)

# --- back up every subscriber file before touching the tree ---
for rel in modified + added:
    src = root / rel
    if src.is_file():
        dst = backup / "local" / rel
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(src, dst)

# Collisions: subscriber-added path that upstream now also ships.
collisions = [p for p in added if p in upstream_files]
for rel in collisions:
    upstream_copy = backup / "upstream" / rel
    upstream_copy.parent.mkdir(parents=True, exist_ok=True)
    blob = subprocess.run(["git", "-C", str(root), "show", f"{upstream}:{rel}"],
                          capture_output=True)
    upstream_copy.write_bytes(blob.stdout)
    report["collisions"].append(
        {"path": rel, "kept": "subscriber",
         "upstreamBackup": str(upstream_copy.relative_to(root))})
    (root / rel).unlink()  # restored from backup after reset

# --- move tracked tree to upstream, then re-apply subscriber side ---
git("reset", "--hard", "--quiet", upstream)
for rel in modified + collisions:
    saved = backup / "local" / rel
    if saved.is_file():
        dst = root / rel
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(saved, dst)
for rel in sorted(tombstones):
    victim = root / rel
    if victim.is_file():
        victim.unlink()  # no forced resurrection

tomb_path.write_text("".join(f"{t}\n" for t in sorted(tombstones)))
(root / ".subscription-merge-report.json").write_text(
    json.dumps(report, indent=2) + "\n")
print(f"Skills library updated at {root} ({base[:8]} -> {target[:8]})")
print(f"kept: {len(added)} added, {len(modified)} edited, "
      f"{len(tombstones)} deleted (tombstone); "
      f"collisions kept-local: {len(collisions)}")
print("Merge report: .subscription-merge-report.json; "
      f"backup: .subscription-backup/{stamp}/")
print("Reference index only: see SKILL.md for the authority model (user directs use).")
PY
