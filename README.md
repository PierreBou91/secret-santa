# 🎅 QG Secret Santa

Un site web festif et hilarant pour organiser votre Secret Santa en famille !

## ✨ Fonctionnalités

- 🕵️ Thème "agent secret de Noël"
- ❄️ Animation de flocons de neige (cliquez dessus !)
- 🎊 Explosion de confettis à la révélation
- 🔐 Système de "login" avec noms de code rigolos
- 📱 Design responsive

## 🚀 Installation

### 1. Configure the draw

Edit `config.yaml`:

- `participants`: the people in the draw.
- `groups` (optional): people in the same group never draw each other (households).
  A misspelled name stops the script.
- `last_year` (optional): last year's `giver: receiver` pairs; nobody draws the same
  person twice in a row. Names not taking part are ignored.
- `categories` + `categories_per_person` (optional): each person draws someone AND
  N different gift categories picked at random, and chooses one of them. Remove the
  list for a classic draw.
- `event.demo`: `true` shows a "Démo" banner and a "random agent" button so anyone
  can try the site without credentials. Set it to `false` for the real draw.

### 2. Generate the assignments

```bash
pip install pyyaml  # if needed
python scripts/generate_santa.py --secret
```

`--secret` hides who gives to whom, so the organizer can take part too. The
script writes `data/assignments.json` (read by the site) and
`data/credentials.txt` (codename + password per person, to send privately).

### 3. Deploy (Dokploy)

The site is a static page served by nginx (see `Dockerfile`; only the files the
page loads are copied, so `credentials.txt` and `config.yaml` are never served).

One app, Dokploy project `Secret Santa`: `secretsanta-web` redeploys on every
push to `main` and serves https://secretsanta.pbou.dev

## 🥚 Easter Eggs

- **Code Konami** : ↑↑↓↓←→←→BA
- **Clic sur flocons** : Fait un son !
- **5 échecs de login** : Message spécial
- **Mode admin** : Login `admin` / `noel`

## 💰 Budget

10 à 20€ (set in `config.yaml`, `event.budget`)

---

Fait avec ❤️ et beaucoup de chocolat chaud 🍫
