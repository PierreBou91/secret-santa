# Secret Santa (family, "Secret Santa des Cousins")

Static website for Pierre's yearly Secret Santa with his cousins. Each person
logs in with a codename + password and sees who they give a gift to. Since
2026 they also draw a gift category ("person + category" variant).

Read `README.md` for the config format and the draw procedure.

## Layout

- `index.html`, `app.js`, `styles.css`, `res/`: the site (no build step, no framework).
- `config.yaml`: participants, groups (households), last year's draw, gift categories, reveal sentences,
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
- Draw rules (Pierre, 2026-12-08): nobody draws someone from their own household
  group (Peyronnet, Bouriat/Sander, Penon, Audibert, in `config.yaml`), and nobody
  draws the same person as last year (2025 final draw = commit a1165ee).
- Categories: 14 kept (the cousins' list minus "moche, mais avec amour" and "de ta
  région"; earlier "expérience à vivre", "luxueux" and "ne soupçonne pas avoir besoin"
  were dropped). Each person gets 3 different random categories and picks one; the
  reveal says so explicitly. Two people can share categories.
- Reveal sentences are plain French ("tu offres un cadeau à ...") because some
  cousins are not fluent; avoid idioms and avoid naming characters who might be
  participants.
- Demo mode (`event.demo: true`): fake festive participants, a "DÉMO" banner, a
  "random agent" button and a "see all categories" button. The real draw sets it to `false`.
- UI copy is French; code, comments and docs are English. No em/en dashes in UI copy.
- Codenames have no number (prefix + suffix, unique ignoring case and accents) and
  login ignores case and accents (Pierre, 2026-12-08: easier to type on a phone).
- Participants are written in alphabetical order in `credentials.txt` and
  `assignments.json`: the draw order revealed the chain (1 gives to 2, 2 to 3...).
- The repo stays PUBLIC, real draw included (Pierre, 2026-12-05: "totally fine, the
  cousins won't cheat"). Committing the real `assignments.json` / `credentials.txt`
  is accepted, even though anyone could read the pairings on GitHub or on the site.

## Current state (2026-12-08)

The REAL 2026 draw is live: 11 participants, generated with `--secret`, so nobody
(Pierre included) has seen the pairs. Never print or read the pairs from
`data/assignments.json`, and don't open the admin view: Pierre takes part. To verify a
draw, run checks that print only OK/booleans (rules, 3 distinct categories each).
Pierre validated the test draw beforehand (`docs/tests/test-draw.md`, 5/5 passed).

## Open questions

- Theme: "agents secrets du Père Noël" was already last year's; Pierre offered a new one.
- "Quelque chose de sa couleur préférée" needs the giver to know that colour
  (the cousins once suggested asking for it on the site).

## Next steps

1. Pierre sends each cousin their codename + password from `data/credentials.txt`, privately.
2. Christmas: gifts exchanged. Next year, `last_year` in `config.yaml` = this draw.
