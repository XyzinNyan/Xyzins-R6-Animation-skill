# Xyzin's R6 Animation skill

A free Claude skill for Roblox **R6** character animation: runs, M1 chains, kicks, dashes, slams, weapon sets, personality idles, parkour, emotes and dances. It gives Claude a workflow (reference → graph → author from numbers → QA gates → critic → previews → Studio), a Python toolkit, and measured numbers from many rated versions, so even a vague prompt ("make a cool run") comes out playable.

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
- **Your own references (optional):** dump KeyframeSequences you have the right to use with `scripts/studio/export_keyframes.lua` and build a library (`references/video-and-reference-numbers.md`). Mixamo clips: download them yourself and keep them local (Adobe's terms).

## Make it yours
`references/house-style.md` is the taste layer: calm torso, detached limbs, flat soles, upright stances, no shake after contact. These came from one animator's ratings. Change the defaults, delete rules you don't want, and add your own from your ratings; keep the matching gates in `references/review-and-qa.md` in step. Everything else is measurement, technique and API facts.

## Credits
- Jespone's Guide to Animations (Roblox DevForum) for the core principles.
- Aeresei's R6 IK + FK Blender Rig, RBXMonkey, and the Roblox Creator documentation.
- Numbers measured from these community R6 packs (keyframes not included): Combat Animations, Dash Animations by Nugget, Evade Animations, Parkour Animations, High Quality R6 Combat Animations, anims by haynob, BestRunAnimR6.

## License
MIT (`LICENSE`). Upload only what you have the right to, and follow Roblox's Terms of Use.
