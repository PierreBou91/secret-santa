# 🎅 QG Secret Santa

Un site web festif et hilarant pour organiser votre Secret Santa en famille !

## ✨ Fonctionnalités

- 🕵️ Thème "agent secret de Noël"
- ❄️ Animation de flocons de neige (cliquez dessus !)
- 🎊 Explosion de confettis à la révélation
- 🔐 Système de "login" avec noms de code rigolos
- 📱 Design responsive

## 🚀 Installation

### 1. Configurer les participants

Éditez le fichier `config.yaml` à la racine du projet :

```yaml
participants:
  - Prénom1
  - Prénom2
  # etc.

# Paires interdites (optionnel) - aucun des deux ne peut offrir à l'autre
exceptions:
  - [Prénom1, Prénom2]  # exemple: couple ou fratrie
```

### 2. Générer les assignations

```bash
pip install pyyaml  # si pas déjà installé
python scripts/generate_santa.py
```

Options :
- `--secret` ou `-s` : Mode secret (l'organisateur ne voit pas les assignations)

### 2. Récupérer les identifiants

Le script affiche les noms de code et mots de passe de chaque participant.
Envoyez à chacun ses identifiants en privé !

### 3. Deploy (Dokploy)

The site is a static page served by nginx (see `Dockerfile`; only the files the
page loads are copied, so `credentials.txt` and `config.yaml` are never served).

- Dokploy project `Secret Santa`
- **staging**: `secretsanta-stg-web`, redeploys on every push to `main`,
  https://staging.secretsanta.pbou.dev
- **production**: `secretsanta-prod-web`, deploys only when a git tag is pushed;
  no domain yet (add one in Dokploy before the first tag)

## 🥚 Easter Eggs

- **Code Konami** : ↑↑↓↓←→←→BA
- **Clic sur flocons** : Fait un son !
- **5 échecs de login** : Message spécial
- **Mode admin** : Login `admin` / `perenoel2024`

## 💰 Budget

10 à 20€ (modifiable dans `scripts/generate_santa.py`)

---

Fait avec ❤️ et beaucoup de chocolat chaud 🍫
