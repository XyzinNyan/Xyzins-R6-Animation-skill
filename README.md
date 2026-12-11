# Xyzin's R6 Animation skill

A free Claude skill for Roblox **R6** character animation: runs, M1 chains, kicks, dashes, slams, weapon sets, personality idles, parkour, emotes and dances.

**What it does best: blocks a reference near 1:1.** Give it an animation (a Roblox clip, a Mixamo clip or a video) and it carries the reference's key poses into an R6 pose model, graphs ours against it channel by channel (torso within ~2°, limbs within ~10°), and changes only what R6, the game or the house style needs, naming each change on the graph. With no reference, it works from measured numbers, so even a vague prompt ("make a cool run") comes out playable.

Around that: QA gates, a critic loop, previews from the in-game camera, and export through Blender or straight to a Studio KeyframeSequence.

Not affiliated with or endorsed by Roblox Corporation.

## What's inside
| Path | What it is |
|---|---|
| `SKILL.md` | The core instructions Claude reads first |
| `references/` | Detail by topic: house style (the taste rules), locomotion, attacks, weapons and stances, dashes and in-game playback, references and video, QA, Blender export, Roblox API and debugging |
| `scripts/` | The toolkit: pose model, example generators, gates and critic sheets, reference library, Studio and Blender tools, a selftest |
| `evals/` | Test prompts for checking the skill after changes (not part of the `.skill` file) |
| `build_skill.py` | Checks and packages the `.skill` file |

## Install
- **Claude app:** download `xyzin-r6-animation-<version>.skill` from Releases and upload it as a skill (where your plan allows custom skills).
- **Claude Code / other agents that read Agent Skills:** copy this folder into your skills folder (for Claude Code: `~/.claude/skills/xyzin-r6-animation/`).

## Requirements
- **Always:** Python 3 (tested on 3.13) with numpy, scipy and matplotlib; ffmpeg for previews and video breakdowns. Check with `python scripts/selftest.py` → ALL GOOD.
- **Studio:** Roblox Studio and a test place that spawns R6, for playback proof. Clips import as KeyframeSequences (`.rbxmx` straight from the toolkit, or through RBXMonkey).
- **Optional, for Blender:** Blender 4.2+ or 5, an R6 control rig (built on [Aeresei's R6 IK + FK Blender Rig](https://devforum.roblox.com/t/r6-ik-fk-blender-rig-v222/3586405); download it there) and the RBXMonkey add-on and Studio plugin. Run the Blender smoke test once (`references/blender-export.md`).
- **Your references:** see "Bringing in references" below.

## Bringing in references
1. **Roblox clips** (near 1:1): open a place with animations you made or have the rights to, paste `scripts/studio/export_keyframes.lua` into the command bar (set `ROOTS` to the rig or folder), and copy each part it writes into ServerStorage → R6Exports into one file, `<SetName>_1.json`, in your work folder's `studio_dump/`. Then run `python scripts/ref/library.py build studio_dump` once. With a Studio MCP, Claude can do all of this for you.
2. **Mixamo clips:** download at 60 fps, then `blender -b --factory-startup --python scripts/blender/mixamo_sample.py -- clip.fbx mixamo_ref/clip.json`. Keep the FBX and the JSON local (Adobe's terms).
3. **Videos:** attach the clip. The skill matches the timing and blocks the poses by eye from numbered contact sheets.

## Make it yours
`references/house-style.md` is the taste layer: calm torso, detached limbs, flat soles, upright stances, no shake after contact. These came from one animator's ratings. Change the defaults, delete rules you don't want, and add your own from your ratings; keep the matching gates in `references/review-and-qa.md` in step. Everything else is measurement, technique and API facts.

## Credits
- Jespone's Guide to Animations (Roblox DevForum) for the core principles.
- Aeresei's R6 IK + FK Blender Rig, RBXMonkey, and the Roblox Creator documentation.
- Numbers measured from these community R6 packs (keyframes not included): Combat Animations, Dash Animations by Nugget, Evade Animations, Parkour Animations, High Quality R6 Combat Animations, anims by haynob, BestRunAnimR6.

## License
MIT (`LICENSE`). Upload only what you have the right to, and follow Roblox's Terms of Use.
