# Changelog

Newest first. The first `## x.y.z` heading is the version `build_skill.py` puts in the `.skill` file name.
Bump the last number for fixes and wording, the middle one for new moves, rules or scripts, the first for changes that
break how people use it (renamed scripts, changed rule numbers).

## 1.0.0
First public release.
- Core SKILL.md with a quick path and a full loop; nine reference files and a ratings template.
- House style U1–U36 as tunable defaults (U35 folded arms on the chest, U36 spells from the off hand).
- Toolkit with example generators (M1 chain, kick chain, spinning hook kick, run, running cross, dash framework, slams,
  greatsword set with personality idles and a movement set, parkour set, two emotes), gates, critic sheets, Blender-free
  previews and `.rbxmx` export, a reference library that builds from your own dumps, Studio import and play-test scripts,
  Blender keying and bake scripts.
- `scripts/selftest.py` (22 sections) runs with no reference data.
- `build_skill.py` checks text, file names, binary contents and the git identity (name, email, history) for personal details, refuses binaries
  it can't read, and writes the `.skill` zip with no file dates, owner IDs or extra fields.
