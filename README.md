# DevOps + Azure Cloud tanulólabor

**Cél:** kezdőként megismerni a Git, Linux/Bash, Python, konténerek, Ansible, CI/CD, Azure, IaC, Kubernetes és monitoring alapjait saját projekteken keresztül.

**Tempó:** rugalmas; 8 rövid modul (~6–8 hét heti 3 x 45–75 perccel). Nem határidő, hanem sorrend. AZ-900 képzés mellett is használható.

## Hogyan használd?

1. Olvasd el a [ROADMAP.md](ROADMAP.md) fájlt.
2. Minden tanulás előtt nézd meg a [PROGRESS.md](PROGRESS.md) legutóbbi bejegyzését.
3. Az elmélet után hajtsd végre a saját mini feladatot. Hibázz nyugodtan a laborban, de rendszerbeállításokat csak megértés után módosíts.
4. A végén töltsd ki a [notes/LESSON-TEMPLATE.md](notes/LESSON-TEMPLATE.md) alapján a napi jegyzetet, és frissítsd a `PROGRESS.md` fájlt.
5. Git commit a tanulás végén.

## Első gyakorlás

A [projects/01-system-check/README.md](projects/01-system-check/README.md) az első, Git-tel követhető Bash-labor.

```bash
cd ~/DevOps/devops-cloud-lab
git init
git add .
git commit -m "chore: initialize DevOps and Azure learning lab"
```

Ha a Git felhasználói azonosítást kér, állítsd be a saját adataiddal (ne az én példámmal):

```bash
git config --global user.name "SAJAT_NEV"
git config --global user.email "SAJAT_EMAIL"
```

A fájlokban **ne tárolj jelszót, tokent, titkos SSH-kulcsot vagy Azure hitelesítő adatot**. A `.gitignore` segít, de a titkokat külön kezeld.

## Biztonság az Azure-ban

A tananyag nagy része lokálisan, költség nélkül gyakorolható. Azure-erőforrás létrehozása előtt ellenőrizd a subscription típusát, a díjakat és a költségfigyelmeztetéseket. A budget-értesítés nem egyenlő a költés automatikus leállításával. A fizetős erőforrásokat a labor végén töröld.

## Hasznos linkek

- AZ-900 aktuális vizsgakövetelmények: https://learn.microsoft.com/en-us/credentials/certifications/resources/study-guides/az-900
- Azure Cloud Concepts: https://learn.microsoft.com/en-us/training/paths/microsoft-azure-fundamentals-describe-cloud-concepts/
- Git könyv: https://git-scm.com/book/en/v2
- GitHub Actions: https://docs.github.com/en/actions/get-started/quickstart
- Podman: https://docs.podman.io/
- Azure költségek: https://learn.microsoft.com/en-us/azure/cost-management-billing/manage/avoid-charges-free-account
Elso Git gyakorlat sikeresen teljesitve.
A projekt Linux rendszerfigyelo scripteket tartalmaz.

## Learning progress

This repository documents my hands-on DevOps and
Microsoft Azure Cloud Engineering learning journey.

Current focus: GitHub Actions and CI/CD.

See [PROGRESS.md](PROGRESS.md) for completed lessons,
practical exercises, knowledge gaps and next steps.

See [ROADMAP.md](ROADMAP.md) for upcoming topics.
