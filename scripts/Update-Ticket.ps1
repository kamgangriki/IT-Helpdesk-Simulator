# ============================================
# Update-Ticket.ps1
# Mettre à jour un ticket existant
# Auteur : Riki Kamgang
# ============================================

param(
    [int]$TicketID,
    [ValidateSet("Ouvert","En cours","Résolu","Fermé")]
    [string]$Statut,
    [string]$Technicien,
    [string]$Commentaire,
    [string]$CsvPath = "..\data\tickets.csv"
)

$tickets = Import-Csv -Path $CsvPath -Delimiter ","
$found = $false

$updatedTickets = $tickets | ForEach-Object {
    if ([int]$_.TicketID -eq $TicketID) {
        $found = $true
        if ($Statut)     { $_.Statut     = $Statut }
        if ($Technicien) { $_.Technicien = $Technicien }
        $_.DateMaj = (Get-Date -Format "yyyy-MM-dd HH:mm:ss")
        Write-Host "✅ Ticket #$TicketID mis à jour !" -ForegroundColor Green
        if ($Statut)     { Write-Host "   Nouveau statut     : $Statut" -ForegroundColor Cyan }
        if ($Technicien) { Write-Host "   Nouveau technicien : $Technicien" -ForegroundColor Cyan }
        if ($Commentaire){ Write-Host "   Commentaire        : $Commentaire" -ForegroundColor Yellow }
    }
    $_
}

if (-not $found) {
    Write-Host "❌ Ticket #$TicketID introuvable !" -ForegroundColor Red
} else {
    $updatedTickets | Export-Csv -Path $CsvPath -NoTypeInformation -Encoding UTF8
}
