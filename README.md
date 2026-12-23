# Devoir Kubernetes — DevOps avancé (M2 / Ingénieur 2, ISI Dakar)

| Champ | À compléter |
|---|---|
| Nom et prénom | Papa Ayib TOURE |
| Matricule | 2026123 |
| Cluster utilisé | Rancher Desktop / Docker Desktop |
| Empreinte n° 1 (début) | matricule  : 2026123
empreinte  : n° 1
date (UTC) : 2026-12-23 20:48:34
machine    : DESKTOP-8NC83HS — Linux 6.18.58.1-microsoft-standard-WSL2
contexte   : docker-desktop
namespace  : ex-2026123 (uid bf57f536-c235-4a1e-8a0f-f7ebae17e909)
nœuds      : docker-desktop=192.168.65.3 uid=8b980ad6-2b03-4105-b752-7669202c7ee2 créé=2026-11-13T19:21:17Z 
kubelet    : v1.36.1
EMPREINTE  : 5b5cbeb85502
 |
| Empreinte n° 2 (après reconstruction) | |

> Le sujet complet (consignes, exercices, barème) est fourni par l'enseignant.
> Ce dépôt contient les scripts dont vous avez besoin. **Ne modifiez pas `scripts/`.**

## Démarrer

Terminal **bash** obligatoire : WSL2 (Ubuntu) sous Windows, `bash` sous macOS, terminal standard sous Linux.
Kubernetes doit être activé dans Rancher Desktop (recommandé) ou Docker Desktop.

```bash
git clone https://github.com/Ayib201/devoir-k8s-2026123.git
cd devoir-k8s-2026123
git config user.name "Papa Ayib Toure"; git config user.email "ayibt2612@gmail.com"
script -q preuves/session.log                 # journal : obligatoire, à garder ouvert
source scripts/params.sh 2026123         # paramètres personnels + invite personnalisée
./scripts/setup-cluster.sh                     # StorageClass + metrics-server
kubectl apply -f k8s/00-namespace.yaml
./scripts/empreinte.sh 1
```

Reconstruction (fin de l'exercice 3) :

```bash
kubectl delete ns $NS --wait
kubectl apply -f k8s/00-namespace.yaml && bash k8s/02-secret.sh && kubectl apply -f k8s/
./scripts/empreinte.sh 2
```

Vous pouvez commiter depuis le journal. À la fin, tapez `exit` pour fermer le journal, puis faites le dernier commit.

## Organisation du dépôt

| Dossier | Contenu |
|---|---|
| `scripts/` | scripts fournis (paramètres, préparation, empreinte, panne) |
| `k8s/` | **vos** manifestes, un fichier par exercice, préfixés : `00-`, `01-`, `02-`, `10-`, `20-`, `30-`, `40-`, `41-`, `50-`, `60-` |
| `preuves/` | journaux `session-*.log`, `empreinte-s*.txt`, `charge.log`, `chronologie.md` |
| `rapport/` | `rapport-<matricule>.pdf` (captures + réponses) |

## Règles de commit

- Au moins **un commit par exercice**, message `exN : …`, poussé immédiatement (`git push`).
- Poussez régulièrement : seuls les commits poussés pendant le créneau comptent.
- Aucun mot de passe ni jeton dans le dépôt.
- Le dernier commit porte le tag `rendu` : `git tag rendu && git push --tags`.
