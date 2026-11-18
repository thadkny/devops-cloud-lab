# Rugalmas, 8 modulos tanulási útvonal

**Forma:** modulonként kb. 2–3 tanulási alkalom, egy alkalom 45–75 perc. A témák nem egyformán nehezek; maradj rajtuk, amíg a kilépő feladat nem megy egyedül. A cél első találkozás mindennel, nem azonnali szakértői szint.

| Modul | Mit tanulunk? | Kilépő projekt / bizonyíték |
|---|---|---|
| 01. Git + GitHub | `init`, `status`, `add`, `commit`, `log`, `diff`, `branch`, `merge`, remote, PR, README | Ezt a labort kezeld Gittel, majd töltsd fel GitHubra |
| 02. Linux + hálózat + automatizálás | fájl/jogosultság, processz, service, log, TCP/IP, DNS, HTTP, SSH, Bash, Python, `curl`, `jq` | `system-check.sh` rendszerjelentés és egyszerű exit code |
| 03. Konténerek | image vs container, registry, port, volume, Dockerfile, Podman/Docker, Compose | Saját kis webszolgáltatás konténerben |
| 04. VM + konfiguráció | KVM/virt-manager, Rocky Linux, SSH kulcsok, Ansible inventory/playbook/idempotencia | Konfiguráld a teszt-VM-et Ansible-lel |
| 05. CI/CD + GitHub Actions | trigger, job, step, teszt, artifact, secrets, build vs deploy | Pull requestre automatikusan fusson egy shell-ellenőrzés |
| 06. Azure + AZ-900 | IaaS/PaaS/SaaS, régiók, subscription/resource group, Compute/Storage/Networking, Entra ID, RBAC, Policy, Azure Monitor, költségek | Microsoft Learn útvonal + költségkontroll terv + biztonságos mini Azure-labor |
| 07. IaC + cloud automatizáció | IaC szemlélet, OpenTofu/Terraform, `plan/apply/destroy`, Bicep/ARM fogalmak, Azure CLI/Cloud Shell | Egyszerű erőforrás-terv; csak költségellenőrzés után éles létrehozás |
| 08. Kubernetes + observability | Pod, Deployment, Service, ConfigMap, Secret, Helm alapok, Prometheus, Grafana, log/metric/alert | Lokális mini app + metrika + rövid projektbemutató |

## AZ-900 fókusz (a 2026. július 20-tól mért vizsgatémák alapján)

1. **Cloud concepts:** megosztott felelősség, public/private/hybrid, skálázás, magas rendelkezésre állás, IaaS/PaaS/SaaS.
2. **Azure architecture and services:** region/AZ, resource group/subscription, VM, App Service, VNet, Storage, Entra ID, MFA, RBAC, Zero Trust.
3. **Management and governance:** Cost Management, tags, Policy, resource locks, Azure Portal/CLI/Cloud Shell, ARM/Bicep, Azure Monitor.

Hivatalos követelmények: https://learn.microsoft.com/en-us/credentials/certifications/resources/study-guides/az-900

## Extra témák, amelyekkel a végén találkozunk (nem első napi telepítések)

- GitHub Actions után Azure DevOps Pipelines összehasonlítás.
- Kubernetes után OpenShift, mert a munkahelyeden is használod.
- Monitoring után Loki/ELK, Alertmanager, riasztások.
- Biztonság minden modulban: titokkezelés, minimális jogosultság, tűzfal, dependency-frissítés.

## Záró mini portfólió

Egy egyszerű HTTP alkalmazás / health endpoint, Git-repo, Dockerfile, CI ellenőrzés, lokális telepítés, monitoring. Ezután külön, opcionális Azure-labor, ha a subscription és a költségkeret biztonságos.
