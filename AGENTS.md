# Secret Santa (family, "Secret Santa des Cousins")

Static website for Pierre's yearly Secret Santa with his cousins. Each person
logs in with a codename + password and sees who they give a gift to. Since
2026 they also draw a gift category ("person + category" variant).

Read `README.md` for the config format and the draw procedure.

## Layout

- `index.html`, `app.js`, `styles.css`, `res/`: the site (no build step, no framework).
- `config.yaml`: participants, exceptions, gift categories, reveal sentences,
  codename/password word lists, `event.demo` flag.
- `scripts/generate_santa.py`: draws assignments and writes
  `data/assignments.json` (read by the site) and `data/credentials.txt` (to send
  privately; never served, see `Dockerfile`).
- `docs/tests/`: Herdr test sheets and Pierre's results.

## Run and test

- Generate: `pip install pyyaml && python scripts/generate_santa.py` (`--secret` hides the pairs).
- Local: `docker build -t secretsanta-local . && docker run --rm -p 18080:80 secretsanta-local`,
  then open http://localhost:18080 (or `python3 -m http.server` from the repo root).
- No automated tests. Check by hand at 390 px (phone) width: demo button reveal,
  category list, admin view (`admin` / `noel`). `docs/tests/category-demo.md` is the sheet.

## Deploy

**Pushing `main` deploys PRODUCTION.** There is deliberately one deploy only (Pierre:
"so uncritical that I don't really care"), no staging, no tags.
Dokploy project `Secret Santa`, app `secretsanta-web` (production environment),
GitHub App provider, trigger push on `main`, https://secretsanta.pbou.dev
(covered by the `*.pbou.dev` wildcard DNS). Moved off GitHub Pages on 2026-11-29
(workflow removed, Pages disabled).

## Decisions

- 2026 variant: person + gift category, chosen by the cousins over the other ideas
  (first letter of the name, favourite colour, White Elephant, etc.).
- Categories are dealt out evenly (shuffle, then repeat when there are more people
  than categories). "Une expérience à vivre" was removed: too hard on a small budget.
- Reveal sentences are plain French ("tu offres un cadeau à ...") because some
  cousins are not fluent; avoid idioms and avoid naming characters who might be
  participants.
- Demo mode (`event.demo: true`): fake festive participants, a "DÉMO" banner, a
  "random agent" button and a "see all categories" button. The real draw sets it to `false`.
- UI copy is French; code, comments and docs are English. No em/en dashes in UI copy.

## Current state (2026-12-05)

Demo is live with 8 fake participants and 6 categories. Pierre sent (or is about
to send) the cousins the demo link to collect feedback on the categories and on
the theme; the drafted message is in `docs/message-cousins.md`. Last year's real draw is gone from the working tree (still in git history).

## Open questions (Pierre and the cousins decide)

- Final category list. Proposed additions not yet chosen: fait main, seconde main,
  qui sent bon, doux, pour l'hiver, inutile mais génial, moche mais avec amour,
  minuscule, couleur préférée, première lettre du prénom, de ta région, qui se joue.
  Also proposed: reword "Quelque chose dont la personne ne soupçonne pas avoir
  besoin" to "Quelque chose d'utile auquel la personne n'a pas pensé".
- Theme: "agents secrets du Père Noël" was already last year's; Pierre offered a new one.
- Who takes part this year (and the exception pairs).
- Can two people get the same category? Today yes, when people outnumber categories.
- **Decide BEFORE the real draw: the repo is PUBLIC.** Committing the real
  `data/assignments.json` (and `credentials.txt`) would make every pairing and
  password readable on GitHub. Options: make the repo private (simplest; the Dokploy
  GitHub App still deploys it), or keep real data out of git (the `Dockerfile` copies
  `data/assignments.json` from the repo, so the file would then have to reach the
  container another way, e.g. a Dokploy file mount). Note that even then, the live
  site serves `assignments.json` to any visitor, so pairings are hidden from casual
  users only, not truly secret.

## Next steps

1. Apply the cousins' feedback (categories, maybe a new theme).
2. Real draw: real names + exceptions in `config.yaml`, `demo: false`, run with `--secret`.
3. Push to `main` (deploys), then send each cousin their credentials from `data/credentials.txt`.
