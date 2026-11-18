# 01/1 – Git első lépések (45–60 perc)

## Elmélet röviden

- **Git:** helyi verziókezelő rendszer.
- **Repository:** az adott projekt változásainak története.
- **Commit:** a projekt egy megnevezett, visszakereshető állapota.
- **GitHub:** online tárhely és együttműködési felület Git repositorykhoz; a Git offline is használható.

## Feladat

1. Nyisd meg a terminált és lépj a `~/DevOps/devops-cloud-lab` mappába.
2. Ellenőrizd: `git --version`.
3. Hozd létre a repositoryt: `git init`.
4. Nézd meg: `git status`.
5. Adj hozzá egy sort a `PROGRESS.md` fájlhoz.
6. Nézd meg: `git diff`, majd `git add PROGRESS.md` és `git diff --cached`.
7. Készíts egy commitot: `git commit -m "docs: add first lesson notes"`.
8. Vizsgáld meg: `git log --oneline -5`.

Ha nincs még Git-azonosság beállítva: `git config --global user.name` és `git config --global user.email` saját adatokkal.

## Önálló kérdések

- Miben különbözik `git add` és `git commit`?
- Miért nem egyenlő a Git és a GitHub?
- Mivel tudod megnézni, mi változott?

## Következő alkalom

Branch létrehozása, README módosítása, merge, majd GitHub repository létrehozása.
