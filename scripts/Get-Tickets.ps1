# ============================================
# Get-Tickets.ps1
# Lister et filtrer les tickets
# Auteur : Riki Kamgang
# ============================================

param(
    [string]$Statut,
    [string]$Priorite,
    [string]$Technicien,
    [string]$CsvPath = "..\data\tickets.csv"
)

Write-Host "=== Liste des tickets ===" -ForegroundColor Cyan

$tickets = Import-Csv -Path $CsvPath -Delimiter ","

if ($Statut)     { $tickets = $tickets | Where-Object { $_.Statut -eq $Statut } }
if ($Priorite)   { $tickets = $tickets | Where-Object { $_.Priorite -eq $Priorite } }
if ($Technicien) { $tickets = $tickets | Where-Object { $_.Technicien -eq $Technicien } }

if ($tickets.Count -eq 0) {
    Write-Host "⚠️  Aucun ticket trouvé." -ForegroundColor Yellow
} else {
    Write-Host "📋 $($tickets.Count) ticket(s) trouvé(s)`n" -ForegroundColor Green
    foreach ($t in $tickets) {
        $color = switch ($t.Priorite) {
            "Critical" { "Red" }
            "High"     { "Yellow" }
            "Medium"   { "Cyan" }
            "Low"      { "Green" }
        }
        Write-Host "[$($t.TicketID)] $($t.Titre)" -ForegroundColor $color
        Write-Host "    Statut: $($t.Statut) | Priorité: $($t.Priorite) | Technicien: $($t.Technicien)" -ForegroundColor White
        Write-Host "    Créé le: $($t.DateCreation)" -ForegroundColor Gray
        Write-Host ""
    }
}
