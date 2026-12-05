# Test: "person + gift category" demo on secretsanta.pbou.dev

Live site, fake participants. Try it on your phone too if you can: that is how the cousins will open it.

## 1. Demo banner and button
Open the site.
Open: https://secretsanta.pbou.dev
Expected: a yellow "Démo : tirage fictif, rien n'est réel !" banner above the card, and a "Tester avec un agent au hasard" button under "Révéler Ma Mission".

## 2. Random agent reveal
Click "Tester avec un agent au hasard".
Expected: confetti, "Bienvenue, <fake name> !", the person to give to in gold, then about a second later a dashed box "ET TON CADEAU DOIT ÊTRE..." with a category such as "Quelque chose de nostalgique".

## 3. Try again
Click "Retour à l'Accueil", then "Tester avec un agent au hasard" again (a few times).
Expected: each time a random agent with their own person and category; the category box animates in again.

## 4. Normal login still works
Back on the home page, type codename `admin` and password `noel`, then "Révéler Ma Mission".
Expected: the "Vue du Père Noël" list shows every pair with its category in orange under it.

## 5. Plain sentences and names
Click "Tester avec un agent au hasard" several times and read the sentence above the gift.
Expected: every sentence plainly says you give a gift to someone (e.g. "Ta mission : faire un cadeau à"); the fake names include Saint Nicolas and Noëlle, no more Comète or Éclair.

## 6. Category list button
On the home page, click "Voir toutes les catégories". Then go back, reveal a random agent and click the same button under the reveal.
Expected: both times a "Les catégories de cadeaux" card lists the 7 categories, and "Retour à l'Accueil" goes back to the home page.

## 7. Phone layout
Open the site on your phone and run steps 2 and 6 there.
Expected: nothing is cut off; the banner is not hidden behind the music button.
