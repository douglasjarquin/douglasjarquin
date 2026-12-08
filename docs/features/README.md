# GitHub Profile verification map

This directory is the maintained source for verifying the user-facing behavior of the GitHub profile README. Read the index before driving the profile, then use the matching feature file as the recipe.

## Baseline preconditions

- The profile is the public page `https://github.com/douglasjarquin`.
- GitHub renders `README.md` from `douglasjarquin/douglasjarquin` on `main`.
- Use a signed-out browser unless a recipe says otherwise. Do not edit the profile while verifying.
- Record the `main` revision being verified.

## Driving conventions

- Start every recipe from the baseline state unless its preconditions say otherwise.
- Prefer the rendered headings and link text a visitor sees over source-only inspection.
- Treat every command as literal. Keep quoted names and flags unchanged.
- Do not change `README.md`, `AGENTS.md`, or workflows as part of a verification run.

## Proof and skip reporting

- Capture the rendered profile, not only the markdown source.
- Record the feature ID and entry point used with every artifact.
- Report an unreachable path with the attempted command and the unmet precondition.
- Do not report a skipped entry point as verified through a different path.

## Feature entry contract

Each feature file starts with an H1 title and one paragraph describing the user-visible behavior. It then uses exactly four H2 sections in this order.

1. `Sub-features` lists short IDs with one line for each behavior.
2. `How to get to it (user POV)` lists every user entry point.
3. `Driving it with <harness>` starts with `Preconditions:` and uses labeled bullets that pair each user action with an exact command and observable result.
4. `Gotchas` lists traps that can waste or invalidate a verification run.

Keep implementation details out of the map. Name only user paths, stable handles, required state, commands, and observable proof.

## Features

- [Profile README](./profile-readme.md) covers the rendered profile introduction, Start here links, How I work, Earlier open source, Writing, and Connect.
