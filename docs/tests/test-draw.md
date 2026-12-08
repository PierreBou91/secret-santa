# Test: test draw with the real participants (secretsanta.pbou.dev)

A TEST draw is live: the 11 real participants, the household groups, last year's pairs excluded, 3 categories each. Logins are in `data/credentials.txt` (open it from the repo).

## 1. Home page
Open the site.
Open: https://secretsanta.pbou.dev
Expected: the normal login page, with no "Démo" banner and no "random agent" button.

## 2. Your own reveal
Log in with your codename and password from `data/credentials.txt`.
Open: data/credentials.txt
Expected: "Bienvenue, Pierre !", the person you give to, and a dashed box "TON CADEAU, AU CHOIX : Choisis une de ces 3 catégories" with 3 different categories.

## 3. Rules in the admin view
Back on the home page, log in with `admin` / `noel` and read the 11 pairs.
Expected: nobody gives to someone of their own group (Peyronnet: Olivia, Gautier / Bouriat-Sander: Charlotte, Pierre, Anna, Valentine / Penon: Ulysse, Margaux, Elzéar / Audibert: Fanny, Olivier), and nobody has the same person as last year (Anna→Elzéar, Elzéar→Fanny, Fanny→Margaux, Ulysse→Gautier, Gautier→Olivier, Olivier→Pierre, Pierre→Olivia, Olivia→Anna).

## 4. Another participant
Log in as one other cousin from `data/credentials.txt`.
Expected: their name, their person, and their own 3 categories, matching the admin view.

## 5. Phone layout
Open the site on your phone and do step 2 there.
Expected: the 3 categories are readable and nothing is cut off.
