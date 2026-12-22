# Generated Video Delivery QC

## Resolve the current brief before generating

- Write the brief as separate parts before spending generation quota. Cover the subject, the setting around the subject, the sequence of beats in order, the framing, the duration, the audio rule, the on-screen text rule, and the role of each reference image.

- Treat a named subject as part of a scene, not as the whole scene, unless the user asked for the subject alone. A pond, a dish, or a product usually still needs the garden, kitchen, or room the user described around it.

- Confirm the whole scene composition in one short line before generating when a narrow reading and a wider reading are both plausible. Skip the confirmation when the user has already locked the format and only the theme or variant is changing.

- Follow the user's latest dated correction and any locked format recorded with it when an older skill, note, schedule, or plan says something different. Name the superseded rule you dropped in your working notes so a later segment does not revive it.

- Count the spoken words against the duration before generating a talking clip. Aim for a script the speaker can finish inside the clip with no long silent tail, and cut or extend the script on paper rather than discovering the mismatch in the finished file.

## Plan around the generation quota

- Budget in generated segments, not finished videos, before promising a recurring cadence. Multiply videos per day by segments per video by days in the quota window, add a reserve for severe-failure regenerations, and compare the total with the known or estimated allowance.

- Label an allowance estimated from past usage as an estimate, with the count it came from. Never present it as an official limit, and do not promise a daily rhythm the arithmetic only supports with no regeneration room.

- Verify reset timing from an authoritative source before stating when generation can resume. When the user asks about usage, quota, or reset timing, use the `subscription_status` skill instead of inferring the mechanism from the limit message, and when no authoritative source is available, say the reset time is unknown instead of naming a date.

- Never invent a refill mechanism. Do not claim quota returns gradually, rolls over day by day, or refills at midnight unless a source actually says so, and say plainly when the reset behavior is unknown.

- Convert a verified reset time into the user's timezone and check it against the actual posting or delivery slots it affects. A reset late in the user's day does not cover that day's earlier slots, so plan cover for them instead of assuming the date alone is enough.

- Keep separate allowances separate. A token balance or other credit does not prove video generation quota remains, so do not offer one as a substitute for the other without evidence.

- Do not schedule repeated generation attempts before a verified reset time on the hope that quota has trickled back. Prepare everything that needs no generation, such as keyframes, scripts, and plans, and once the reset is verified, set the first new production after it.

- When a limit interrupts a batch, report which slots are complete, which are not, what stock covers each upcoming slot, and the honest risk of any re-edit cover, such as reused footage still being recognized as a duplicate. Bring that cover plan with the bad news instead of waiting to be asked.

## Generate in checkable pieces

- Generate an image keyframe first when a face, a product shape, or a worn item must match a reference. Check the keyframe against the reference and animate only a keyframe that passes.

- Give each segment one main change and a visible end state. Start the next segment from that end state so no beat is skipped and nothing jumps straight to its final position.

- State the role of each reference in the prompt. Say which image defines identity, which defines product shape and colors, and which defines setting or light.

- Finish the full set the user asked for before regenerating anything that is merely imperfect. Spend remaining quota first on severe failures such as a wrong product shape, a changed face, or a broken sequence.

- Stop generating and report plainly when a quota or rate limit is hit. Do not retry the same generation in a loop, and check whether a failed call already produced a file before repeating it.

## Inspect the actual file, not the prompt

- Probe every finished file with `ffprobe` through `muse.exec` and read the duration, resolution, and stream list from the output. Compare them with the brief instead of trusting the generation request.

- Extract one frame per second with `ffmpeg -i input.mp4 -vf fps=1 frame%03d.jpg` and add the first frame, the last frame, and frames around every segment join. Open the frames with `muse.read` and look at them.

- Place each extracted frame beside the reference it must match and compare named attributes one by one. For a worn or held product, compare silhouette, proportions, color blocks, band or trim width and placement, and any markings, for that exact variant.

- Reject a general resemblance as a pass. A clip that shows the right kind of object in roughly the right colors still fails when its shape differs from the reference beside it.

- Count people, hands, and repeated objects in every extracted frame. Check fingers, contact with objects, weight, heat, and other physical logic, including hands touching things that would be hot, sharp, or heavy.

- Walk the frames in order and check the sequence beat by beat. Fail a clip when a step is missing, an object teleports to its final place, weather or light starts partway through, or the setting loses the context the brief asked for.

- Check the first three seconds on their own frames. Look for stray objects being held, generator text or logos, unwanted subtitles, misspelled hook text, and text covering the face or product.

- Check lip movement against the voice at the start, middle, and end of a talking clip. Run `ffmpeg -i input.mp4 -af silencedetect=noise=-40dB:d=0.4 -f null -` through `muse.exec` and fail a clip whose voice ends well before the picture or leaves a silent tail the brief did not allow.

- Verify the audio rule from the file itself. When the rule is silence, confirm there is no audio stream, and when the rule is scene sound only, remove or replace synthetic audio you cannot verify instead of claiming it is clean. Deliver a silent version when the rule allows it and the generated sound cannot be verified.

- Treat a spectrum or loudness reading as evidence about level, not about content. It does not prove the absence of chirps, voices, music, or other non-scene sounds, so say that part is unverified when you cannot actually check it.

## Check the batch as a batch

- Build a per-item variation list before generating a set that will be posted as separate items. List every dimension the user wants varied, such as background or setting, angle and hook, script wording including any price phrase, movements, outfit or companion items, variant order, caption, and call to action.

- Compare each item against every other item in the set and against the previous batch on those dimensions. A shared background, a repeated hook, or the same script wording is a batch failure even when each video passes on its own, so change the plan before spending quota on it.

- Treat a repeated user instruction that every item must differ as a lock on all the dimensions they named, not only the last one mentioned.

- Verify the finished frames and text against the variation list, not only the plan. Confirm the backgrounds and movements that actually rendered differ as listed, and search the scripts, hooks, captions, and calls to action for exact repeats before calling the batch non-duplicate.

## Prepare the delivery encode

- Check the delivery encode on the final file, not only the picture. Read the video codec, profile, and pixel format, the average and nominal frame rates, and the audio codec, channel count, and sample rate with `ffprobe`, check that the MP4 moov atom sits before the mdat atom, and run a full decode with `ffmpeg -v error -i input.mp4 -f null -` through `muse.exec` to catch corrupt frames a probe alone misses.

- Treat variable frame rate, mono or unusual audio, or a moov atom after the mdat atom as a phone playback risk even when the file decodes locally. A file that opens on this machine can still fail on the user's phone.

- Re-encode a delivery copy when the encode is risky, keeping the exact duration and resolution from the brief. Use constant frame rate at the brief's rate or 30fps, H.264 with yuv420p, AAC-LC stereo audio when the brief has sound and no audio track when the brief requires silence, and faststart so playback can begin before the whole file downloads.

- Probe and fully decode the exact re-encoded file you will send, and confirm its duration still matches the brief after the re-encode. Send that verified copy, not the original generator output.

## Decide pass, repair, or report

- Call a video or batch passed only when every check the brief requires was actually done on the finished files, including the batch variation check when items must differ and the delivery encode check on the exact files being sent. A prompt that asked for the right thing is not evidence that the result contains it.

- Report the checks you did and any flaw or unverified part that remains. Never claim strict QC, a clean pass, or no defects from a general look, a few sparse frames, or the generation settings.

- Repair in editing what editing can fix, such as hook text, unwanted subtitles, a silent tail, or a removable audio track. Regenerate only the failing segment or video when the picture itself is wrong.

- Send a video with a defect you cannot fix only with the defect named plainly, or hold it and say what is missing. Do not let the user be the first person to spot a defect your QC was meant to catch.

- Record the result per video in the batch notes, including which reference each frame was compared with. Keep the record factual so the next batch starts from what was verified, not from what was intended.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Build a side-by-side contact sheet of extracted frames next to their references when a batch has several variants. Differences in shape and color placement are easier to see in one sheet than across separate files.

- Use a user-approved clip or keyframe as an extra anchor beside the original reference. It shows the framing, light, and movement the user already accepted, which a product photo alone does not.
