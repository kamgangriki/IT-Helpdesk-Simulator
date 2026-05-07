# ============================================
# New-Ticket.ps1
# Créer un nouveau ticket d'incident
# Auteur : Riki Kamgang
# ============================================

param(
    [string]$Titre,
    [string]$Description,
    [ValidateSet("Low","Medium","High","Critical")]
    [string]$Priorite = "Medium",
    [string]$Demandeur,
    [string]$Technicien = "Non assigné",
    [string]$CsvPath = "..\data\tickets.csv"
)

# Générer un ID unique
$tickets = Import-Csv -Path $CsvPath -Delimiter ","
$lastID = if ($tickets.Count -gt 0) { ($tickets | Measure-Object -Property TicketID -Maximum).Maximum } else { 0 }
$newID = $lastID + 1

$ticket = [PSCustomObject]@{
    TicketID     = $newID
    Titre        = $Titre
    Description  = $Description
    Priorite     = $Priorite
    Statut       = "Ouvert"
    Technicien   = $Technicien
    Demandeur    = $Demandeur
    DateCreation = (Get-Date -Format "yyyy-MM-dd HH:mm:ss")
    DateMaj      = (Get-Date -Format "yyyy-MM-dd HH:mm:ss")
}

# Ajouter au CSV
$ticket | Export-Csv -Path $CsvPath -Append -NoTypeInformation -Encoding UTF8

Write-Host "✅ Ticket #$newID créé avec succès !" -ForegroundColor Green
Write-Host "   Titre     : $Titre" -ForegroundColor Cyan
Write-Host "   Priorité  : $Priorite" -ForegroundColor Cyan
Write-Host "   Demandeur : $Demandeur" -ForegroundColor Cyan
Write-Host "   Statut    : Ouvert" -ForegroundColor Cyan
