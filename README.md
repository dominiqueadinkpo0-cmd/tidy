# tidy

> La camelote de build (node_modules, caches, logs…) en ligne de mire.
> 100 lignes de bash, zéro dépendance, zéro risque.

`tidy` parcourt vos projets, montre ce que le junk de build vous coûte
en disque — avec l'âge de chaque élément — et ne supprime **que sur
demande explicite**. Paranoïa par défaut.

```
$ tidy ~/projets
   40j     2.1MB  projets/web/node_modules
    0j     4.0KB  projets/api/__pycache__
→ 2 élément(s), 2.1MB récupérables.
Lance « tidy clean » quand tu es sûr.
```

## Pourquoi

Chaque développeur réimplémente ce `find` une fois par mois et l'oublie
dans un coin. tidy est la version soignée : sûre, lisible, copiable.

## Installation

```bash
git clone https://github.com/<vous>/tidy.git && cd tidy
./install.sh                    # dans ~/.local/bin (ou PREFIX=/usr/local ./install.sh)
```

Ou à la main : `cp tidy /usr/local/bin/ && chmod +x /usr/local/bin/tidy`

Prérequis : bash, coreutils (find, du, stat, numfmt) — tout Unix sérieux
les a déjà.

## Utilisation

```bash
tidy                            # liste dans le répertoire courant
tidy clean                      # supprime réellement (confirmation inutile :
                                #   la vraie confirmation, c'est la liste d'avant)
tidy -o 30 clean ~/dev          # uniquement ce qui dort depuis 30+ jours
tidy -q                         # résumé seul
tidy ~/projets ~/work           # plusieurs chemins
```

### Sécurité — la partie qui compte

- **Jamais de suppression sans le mot `clean`.** Le défaut est un simple
  rapport.
- **`--older-than JOURS`** : le junk récent n'est pas touché — votre
  projet actuel ne peut pas être amputé par accident.
- **Liste blanche** `~/.config/tidy/protect` : un préfixe de chemin par
  ligne ; ces arbres sont ignorés même en mode clean.

```bash
# ~/.config/tidy/protect
/home/moi/travail/client-critical
/opt/legacy
```

## Ce que tidy considère comme junk

`node_modules` · `__pycache__` · `.venv`/`venv` · `dist` · `build` ·
`.cache` · `.pytest_cache` · `.mypy_cache` · `.ruff_cache` · `.next` ·
`target` · `*.log` · `.DS_Store` · `Thumbs.db`

C'est volontairement court et consensuel. Étendez-le dans votre copie si
besoin — c'est 3 lignes.

## Licence

MIT — faites-en ce que vous voulez, mention non requise mais bienvenue.
