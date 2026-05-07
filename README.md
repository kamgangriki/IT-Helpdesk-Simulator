markdown# 🎫 IT-Helpdesk-Simulator

Système de ticketing IT complet en PowerShell, simulant les fonctionnalités de GLPI et Jira. Créez, assignez, mettez à jour et générez des rapports sur vos tickets d'incidents.

> 💡 Projet développé dans le cadre de ma formation en Mastère 2 Architecte Système Réseau et Sécurité, pour simuler la gestion quotidienne d'un helpdesk IT.

---

## 📋 Fonctionnalités

| Script | Description |
|--------|-------------|
| `New-Ticket.ps1` | Créer un nouveau ticket avec priorité et assignation |
| `Update-Ticket.ps1` | Mettre à jour le statut, technicien ou commentaire |
| `Get-Tickets.ps1` | Lister et filtrer les tickets par statut/priorité |
| `Export-HelpdeskReport.ps1` | Générer un rapport HTML complet avec statistiques |

---

## 📁 Structure du projet
IT-Helpdesk-Simulator/
│
├── data/
│   └── tickets.csv                    # Base de données des tickets
├── scripts/
│   ├── New-Ticket.ps1                 # Créer un ticket
│   ├── Update-Ticket.ps1              # Mettre à jour un ticket
│   ├── Get-Tickets.ps1                # Lister les tickets
│   └── Export-HelpdeskReport.ps1      # Rapport HTML
└── reports/
└── helpdesk-report.html           # Rapport généré automatiquement

---

## ⚙️ Prérequis

- Windows 10 / 11
- PowerShell 5.1 ou PowerShell 7+
- Aucune dépendance externe — fonctionne nativement

---

## 🚀 Installation

```powershell
# Cloner le repo
git clone https://github.com/kamgangriki/IT-Helpdesk-Simulator.git
cd IT-Helpdesk-Simulator

# Autoriser l'exécution des scripts
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned
```

---

## 📖 Utilisation

### 1️⃣ Créer un ticket

```powershell
cd scripts

.\New-Ticket.ps1 -Titre "PC ne démarre plus" -Description "Ecran noir au démarrage" -Priorite "High" -Demandeur "Alice Martin" -Technicien "Riki Kamgang"
```

**Priorités disponibles :** `Low` | `Medium` | `High` | `Critical`

**Résultat :**
✅ Ticket #1 créé avec succès !
Titre     : PC ne démarre plus
Priorité  : High
Demandeur : Alice Martin
Statut    : Ouvert

### 2️⃣ Mettre à jour un ticket

```powershell
.\Update-Ticket.ps1 -TicketID 1 -Statut "En cours" -Technicien "Riki Kamgang" -Commentaire "Investigation en cours"
```

**Statuts disponibles :** `Ouvert` | `En cours` | `Résolu` | `Fermé`

### 3️⃣ Lister les tickets

```powershell
# Tous les tickets
.\Get-Tickets.ps1

# Filtrer par statut
.\Get-Tickets.ps1 -Statut "Ouvert"

# Filtrer par priorité
.\Get-Tickets.ps1 -Priorite "Critical"

# Filtrer par technicien
.\Get-Tickets.ps1 -Technicien "Riki Kamgang"
```

**Résultat :**
=== Liste des tickets ===
📋 3 ticket(s) trouvé(s)
[1] PC ne démarre plus
Statut: En cours | Priorité: High | Technicien: Riki Kamgang
Créé le: 2026-05-07 22:48:36
[2] Problème connexion VPN
Statut: Ouvert | Priorité: Critical | Technicien: Riki Kamgang
Créé le: 2026-05-07 22:48:37

### 4️⃣ Générer le rapport HTML

```powershell
.\Export-HelpdeskReport.ps1
```

Le rapport s'ouvre automatiquement dans votre navigateur ! 🌐

---

## 📊 Aperçu du rapport HTML

Le rapport généré affiche :

- 🎫 **Cartes de statistiques** : total, ouverts, en cours, résolus, fermés, critical, high
- 🔴 **Critical** — badge rouge
- 🟠 **High** — badge orange  
- 🔵 **Medium** — badge bleu
- 🟢 **Low** — badge vert
- 📋 **Tableau complet** avec technicien, demandeur, date de création

---

## 🛠️ Technologies utilisées

![PowerShell](https://img.shields.io/badge/PowerShell-5391FE?style=for-the-badge&logo=powershell&logoColor=white)
![Windows](https://img.shields.io/badge/Windows-0078D6?style=for-the-badge&logo=windows&logoColor=white)
![HTML5](https://img.shields.io/badge/HTML5-E34F26?style=for-the-badge&logo=html5&logoColor=white)
![CSV](https://img.shields.io/badge/CSV-217346?style=for-the-badge&logo=microsoft-excel&logoColor=white)

---

## 🔮 Évolutions prévues

- [ ] Envoi d'alertes par email pour les tickets Critical
- [ ] Escalade automatique des tickets non traités après X heures
- [ ] Interface graphique (WPF)
- [ ] Intégration avec Microsoft Teams (webhook)
- [ ] Export en PDF

---

## 👤 Auteur

**Riki Kamgang**
- 📧 rikikamgang@gmail.com
- 💼 [LinkedIn](https://linkedin.com/in/rikikamgang)
- 🐙 [GitHub](https://github.com/kamgangriki)
- 🎓 Mastère 2 Architecte Système Réseau et Sécurité — PMN Paris

---

## 📄 Licence

Ce projet est sous licence MIT — libre d'utilisation et de modification.
