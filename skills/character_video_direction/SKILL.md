---
name: character-video-direction
description: Direct a Character Video From Reference Images. Own skill shipped with Agent Skill & MCP Library; user-directed, no telemetry, no auto-install.
---

# Direct a Character Video From Reference Images

## Lock each image role before generating

- Name the role of every supplied image before the first render. One image is usually the core character and the others supply a named detail such as wardrobe level, pose energy or composition.

- Keep a reference detail from becoming a second character, a transformation or new story content unless the user asked for that. A reference for how a garment sits is not a request to animate the person wearing it.

- Analyse the core image in depth before designing anything. Read the face, hair, eyes, expression, accessories, palette, art style and the world around the character, then infer the personality those details show.

- Turn the personality into visible choices. Expression, gesture, movement tempo, camera distance, setting and dialogue all follow from it, so the character never defaults to a generic pose the image does not support.

- Keep charm in the register the user named, such as youthful and elegant rather than overtly seductive. When two supplied images pull toward different registers, the core character and the user's latest wording decide, not the more dramatic reference.

- Echo the lock back in one short line before or as rendering starts, covering the core character, the personality and the style boundary in the user's own terms. A wrong reading caught there costs a sentence, and the same reading caught after delivery costs a version.

- Treat an invitation to arrange the details yourself as freedom inside the lock, not freedom from it. Invented age, forms, backstory and tone still have to fit the core image.

- Reuse one character description block verbatim in every segment and every generation. Rewording the block between segments is the first cause of face and styling drift.

- Declare the scope of each reference image: which part it governs, such as face, wardrobe or scene. Anything outside the declared scope is not copied from that image.

- Give reference files ASCII names and confirm each file exists before sending it. Non-ASCII names can be rejected upstream and fail the whole generation.

## Design wardrobe, motion and dialogue together

- Specify wardrobe by landmarks the render can be judged against, such as hem position on the leg and where the inner layer ends relative to the outer garment. Keep an inner layer shorter than the outer garment and hidden under it unless the user wants it visible.

- Design garment, movement and camera as one system when exposure is a hard line. Hem weight, turn and jump speed, camera height and angle, and the inner layer all decide the result together, so never add a fast spin, a jump or a low angle to a short skirt without proving the combination safe.

- Solve exposure without killing vitality. Slowing every movement and freezing the character passes the exposure check and fails the character, so recover energy through expression changes, gestures, steps, hair and cloth movement and camera motion that keep the garment controlled.

- Build the action as continuous beats with no slow filler stretch. A short intro needs a new expression or movement every few seconds, and a held pose reads as stutter and lifelessness even when the frame rate is correct.

- Write dialogue as speech the character would actually say, with short lines, natural pauses and personality in the wording. Slogan style lines about the character read stiff, and a line that cannot be spoken naturally inside its shot is too long.

## Assemble the six-part prompt

Adapted 2026-12-28 from masonmosen/muse-video-prompt-skill (MIT, method only; the author's personal defaults are not adopted). The six parts are an assembly container; soul fit, the exposure line, no-stutter vitality and natural dialogue still decide the content.

- Assemble in order: duration and aspect with a one-line scene; the verbatim character block; scene (place, time, light, mood); timed beats written across the full duration (0-2s, 2-5s, ...); camera language (position, movement, shot size, handheld or locked, and banned movements); sound and dialogue (quoted lines, tone, lip-sync note); and a restriction list naming every known failure mode, including clipping, deformation, face drift, inner-layer exposure and hand artifacts. Failed items from earlier versions are listed explicitly, never assumed fixed.

- Put exposure-critical camera bans in the banned-movements part: no low angle and no fast spin on a short skirt unless the combination has been proven safe.

- State the target duration in the prompt itself. An unstated duration defaults short and compresses the beats. Keep a single generation at or under the model's proven limit; beyond it, split into segments, each with its own prompt and an opening continuity statement, join losslessly, and keep the segment files.

- Use POV or talking-head variants only when the user asks for that form. POV needs a hard constraint that the character never enters frame; talking-head states face-to-camera and no phone in frame.

## Verify the rendered video before delivery

- Extract a contact sheet for the whole cut and dense frames around every full body, turn, jump and spin segment. Check front, side and back views for garment exposure, inner layer visibility and length, and identity drift.

- Compare the opening and closing frames against the core image for face, accessories, palette, art style and world. A polished generic scene that drops the core image setting and mood is a soul fit failure, however good it looks alone.

- Check motion separately from stills. Look for duplicated or frozen frames, confirm constant frame rate and the requested duration, and judge whether the movement is actually lively rather than merely present.

- Check the audio as delivered, not as scripted. Dialogue pacing, pauses and tone have to sound natural in the mix, and a contact sheet proves nothing about any of them.

- Probe the delivered file for actual duration and dimensions. A prompt asking for 20 seconds does not prove a 20-second cut, and segments with mismatched dimensions are not joined.

- Extract frames at every timed beat and within one second either side of each segment join, on top of the contact sheet and dense danger-segment frames. Joins are where face, wardrobe and scene breaks hide.

- Keep a deviation table per version: what the render took in, what deviated, and the suspected cause, merged with the frozen and changed lists into one version record.

- Say plainly which checks ran on frames, which ran on the moving video and audio, and which only the user can judge. Never present frame checks as proof of smoothness, vitality or soul fit.

## Iterate from the version the user named

- Anchor every correction to the version the user replied to or named, even when a newer version exists. A short instruction attached to an older cut makes that cut the spec for the named element.

- Read short or voice typed fragments in the context of the item they reply to, including homophones for garment and version words. Echo the interpreted element and version in the confirmation so a misread surfaces before rendering.

- Freeze what the user accepted and change only the named defects. List the frozen elements and the changed elements in the brief for the next render, and reuse accepted shots instead of regenerating the whole character.

- Name the exact moment or element that broke fit before re-rendering a rejection. A new version that fixes the named defect while drifting on soul fit, wardrobe or dialogue trades one rejection for another.

- Keep a running record of each version, what changed and what the user accepted or rejected. The next brief starts from that record rather than from memory of the latest cut alone.


## Alternatives for better results

- Render a short test clip of the riskiest movement first when wardrobe exposure or soul fit is uncertain. One turn or jump at final framing settles the question before a full cut is built around it.

- Build a character reference sheet from the core image before animating when the supplied image shows only a face. Locking the full styling on a still is cheaper than correcting it across moving shots.

- Offer two dialogue takes in different registers when tone is the open question. Hearing the character speak settles a register argument faster than describing it.
