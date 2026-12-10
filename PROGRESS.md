# Haladásnapló

**Utolsó frissítés:** 2026-12-07
**Aktuális modul:** 05 – CI/CD (16. lecke)
**Következő lecke:** 16. lecke IV. – CI pipeline hibakezelése, regressziós gyakorlat
**Legutóbbi állapot:** A Bash funkcionális teszt és a GitHub Actions workflow javításánál tartunk. A végleges helyi teszt és a GitHub Actions futások eredménye még ellenőrizendő.

## Modulok

- [x] 01 Git és GitHub – alapozó tananyag
- [ ] 02 Linux, Bash, Python, hálózat – Linux és Bash alapok áttekintve; további gyakorlás, Python és hálózat később
- [ ] 03 Konténerek – következő nagy témakör
- [ ] 04 VM és Ansible
- [ ] 05 CI/CD – folyamatban
- [ ] 06 Azure AZ-900 – alapozó jegyzetek készültek
- [ ] 07 IaC
- [ ] 08 Kubernetes és monitoring

## Napló (minden alkalom végén frissítsd)

| Dátum | Téma | Mit készítettem? | Mi maradt kérdés? | Következő |
|---|---|---|---|---|
| 2026-11-18 | Tanulólabor indítása | Roadmap és projektstruktúra | — | Git repo inicializálás |
| 2026-11-19 | Git és GitHub | Branchek, staging, merge, cherry-pick, konfliktuskezelés gyakorlása | Önálló rutinszerzés | CI/CD |
| 2026-11-24 | Bash ellenőrzés és tesztelés | Shebang javítása, első funkcionális teszt | Útvonalhiba, exit code, hiányos teszt | Teszt továbbfejlesztése |
| 2026-11-26–27 | Tudásfelmérők | Korábbi összesítés: 7/10 és 6/10, összesen 13/20 | Útvonalak, staging, Bash, GitHub Actions, szűrés | Célzott gyakorlás |
| 2026-12-07 | Ismétlés, funkcionális teszt és CI | Feature branch, tests könyvtár, útvonal- és vezérlési hibák feltárása, workflow szerkesztése, yamllint | Végleges tesztkód és CI futás még ellenőrizendő | CI regresszió: siker → hiba → siker |

## Folytatási üzenet ChatGPT-nek

Másold be vagy csatold ezt a fájlt, és írd: „A DevOps + Azure tanulást a PROGRESS.md alapján folytassuk. A 16. lecke IV. részénél tartunk: CI pipeline hibakezelése. A következő lépés a kiindulási sikeres CI-futás ellenőrzése, majd a szándékos regresszió és javítása. Új tudásfelmérő helyett gyakorlati feladatokat kérek.”

---

# Tanulási állapot – 2026-11-19

## Tanulási cél
DevOps és Cloud Engineering elsajátítása, kiemelten
Microsoft Azure környezetben.
Felkészülés az AZ-900 képzésre.
Gyakorlati, rövid modulokban történő tanulás Nobara Linuxon.

## Git – elvégzett tananyag

- [x] Git alapfogalmak, repository, commit, HEAD
- [x] git init, status, add, commit, log
- [x] git branch és git switch
- [x] Feature branchek létrehozása
- [x] Git merge és fast-forward
- [x] Git cherry-pick
- [x] Git remote, origin, push és upstream
- [x] GitHub hitelesítés és sikeres push
- [x] Git fetch, pull és --ff-only
- [x] Staging area és fájlállapotok
- [x] git diff és git diff --staged
- [x] git add -p bemutatása
- [x] Merge conflict feloldásának tananyaga

## Gyakorlati projektek

- devops-cloud-lab: alap Git repository
- system-info.sh: rendszerinformációs script
- disk-check.sh: lemezfigyelő script
- git-merge-lab: merge és cherry-pick gyakorlat
- git-staging-gyakorlat: staging area gyakorlat
- git-conflict-lab-01: merge conflict gyakorlat

## Megerősítendő tudás

- [ ] Merge conflict önálló megoldásának ellenőrzése
- [ ] Merge és cherry-pick biztos alkalmazása
- [ ] git add -p önálló használata
- [ ] Git parancsok szintaxisának gyakorlása

## CI/CD – aktuális állapot (frissítve 2026-12-07)

- [x] CI és CD alapfogalmak bemutatása
- [x] GitHub Actions elméleti áttekintése
- [x] YAML workflow felépítésének bemutatása
- [x] Bash szintaktikai ellenőrzés és ShellCheck helyi használata
- [x] Funkcionális teszt alapjai, assertion, exit code
- [x] Workflow fájl szerkesztése, YAML-hibák felismerése
- [ ] Végleges, hordozható funkcionális teszt ellenőrzése
- [ ] Első GitHub Actions workflow futtatásának ellenőrzése (syntax, lint, test)
- [ ] Szándékos CI-hiba előidézése és javítása
- [ ] Pull Request automatikus ellenőrzése
- [ ] Branch protection / kötelező státuszellenőrzések lehetőségeinek áttekintése
- [ ] Merge és a 16. lecke lezárása

## Következő témák (frissítve 2026-12-07)

1. CI pipeline hibakeresés, regressziós gyakorlat
2. Pull Request, merge, branch protection
3. Docker alapok
4. Docker gyakorlati projekt és Docker Compose
5. Konténerizált CI/CD
6. Ansible
7. Azure AZ-900 alapok, Terraform és Infrastructure as Code
8. Kubernetes, monitoring és záróprojekt

## Tanulási szabályok

- Minden parancshoz rövid magyarázat.
- Gyakorlati feladat minden új témakörben.
- Rövid tudásellenőrzés a leckék végén, igény szerint; jelenleg a felhasználó kihagyja az újabb tudásfelmérőt.
- A PROGRESS.md frissítése lezárt modulok után, illetve megálláskor.
- Nem jelölünk késznek nem igazolt gyakorlati feladatot.
- Következő alkalommal a PROGRESS.md alapján folytatjuk.

---

# Tanulási állapot – 2026-12-07

## 16. lecke – Automatizált funkcionális tesztelés és CI

### Mai tananyag

- Assertion, pozitív és negatív tesztesetek, fail-fast, test coverage, regressziós tesztelés.
- `grep -Eq`, regex, here string (`<<<`), kimenet és exit code mentése.
- Abszolút és relatív elérési útvonal, hardcoded path, hordozhatóság.
- `BASH_SOURCE[0]`, `dirname`, `pwd`: a teszt helyéhez viszonyított útvonal.
- Unreachable code: a régi if/else mindkét ágában szereplő exit miatt az új ellenőrzések nem futottak le.
- Guard clause: csak hiba esetén korai kilépés, sikeres exit a teszt végén.
- GitHub Actions: trigger, workflow, job, runner, checkout, steps, dependency, least privilege.
- `yamllint` ellenőrzés: hiányzó `---` figyelmeztetés, sorvégi szóköz; önmagában nem ellenőrzi a workflow GitHub Actions-sémáját (`actionlint` erre való).
- CI hibakeresés, regresszió, quality gate – elmélet és a következő gyakorlati feladat bemutatása.

### Projekt: utolsó ismert állapot

- Környezet: Nobara Linux, KDE, Bash.
- Repository: `~/Asztal/devopds/devops-cloud-lab/`
- Utolsó képernyőképen látható branch: `feature/functional-testing`.
- `scripts/disk-check.sh`: javított shebang, `echo "disk usage"`, `df -h /` a szándékos hibáztatás során ki/be kapcsolandó.
- `tests/test-disk-check.sh`: a teszt átkerült a tests könyvtárba; a régi teszt PASS eredménye igazolt, de a teljes javított változat végső eredménye nem.
- `.github/workflows/bash-ci.yml`: fájl létrejött; a képernyőképen még hiányos volt (csak `steps:`), a teljes javított YAML megadva. A mentés, commit, push és sikeres futás nincs külön igazolva.
- A fejlesztési ágat még ne merge-eld, amíg az ellenőrzések nem sikeresek.

### A teszt célállapota

```bash
#!/bin/bash

SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd) || exit 1
output=$(bash "$SCRIPT_DIR/../scripts/disk-check.sh")
status=$?

if [[ "$status" -ne 0 ]]; then
    echo "FAIL: Script execution failed"
    exit 1
fi

if [[ "$output" != *"disk usage"* ]]; then
    echo "FAIL: Missing header"
    exit 1
fi

if ! grep -Eq '[[:space:]][0-9]+%[[:space:]]+/[[:space:]]*$' <<< "$output"; then
    echo "FAIL: Missing disk usage data"
    exit 1
fi

echo "PASS: disk-check.sh"
exit 0
```

A regex a kimenet formátumát ellenőrzi, nem a számok tényleges helyességét. A `df -h /` aktív állapotában sikeres futást, kikommentezve hibát várunk.

### CI workflow célállapota

A workflow egy Ubuntu runneren egymás után futtatja: checkout, ShellCheck telepítése, Bash syntax check minden scriptre, ShellCheck, funkcionális teszt. Trigger: minden push, valamint a main ágra irányuló pull request; token: `contents: read`. A leckében megadott checkout verzió: `actions/checkout@v6`.

## Folytatás – 2026-12-08 (tervezett)

**16. lecke IV. – CI pipeline hibakezelése.**

- [ ] Projekt állapotának ellenőrzése: branch, status, log, a három érintett fájl tartalma.
- [ ] Ellenőrizni a végleges tesztet helyben és a workflow-t `yamllint` segítségével.
- [ ] Szükség esetén commit és push; igazolni az első sikeres GitHub Actions futást.
- [ ] Szándékosan kikommentezni a `df -h /` sort a feature branchen.
- [ ] Igazolni helyben: syntax PASS (0), ShellCheck PASS (0), funkcionális teszt FAIL (1).
- [ ] Hibás változtatás commitja: `test: simulate functional regression`, majd push.
- [ ] GitHub Actions log megvizsgálása: Functional testing FAILED, exit code 1.
- [ ] `df` visszaállítása, helyi PASS (0), commit: `fix: restore disk usage reporting`, majd push.
- [ ] Igazolni a CI siker → hiba → siker sorrendjét.
- [ ] Pull Request, branch protection / required checks áttekintése, merge.
- [ ] PROGRESS.md frissítése, leckejegyzet, 16. lecke lezárása.
- [ ] 17. lecke – Docker és konténerek elkezdése.

Első parancsok a folytatáskor (nem módosítanak fájlokat):

```bash
cd ~/Asztal/devopds/devops-cloud-lab
git branch --show-current
git status
git log --oneline -5
cat scripts/disk-check.sh
cat tests/test-disk-check.sh
cat .github/workflows/bash-ci.yml
```

## Tudásmegerősítés

A korábbi összesítés alapján külön gyakorlást igényelnek: relatív útvonalak, GitHub Actions kulcsszavak, staging, Bash exit code, grep/awk/sed. A tanulás folytatása most gyakorlati feladatokkal, nem újabb teszttel történik.
