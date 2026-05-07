# ============================================
# Export-HelpdeskReport.ps1
# Génère un rapport HTML complet
# Auteur : Riki Kamgang
# ============================================

param(
    [string]$CsvPath = "..\data\tickets.csv",
    [string]$OutputHtml = "..\reports\helpdesk-report.html"
)

$tickets = Import-Csv -Path $CsvPath -Delimiter ","
$dateGeneration = Get-Date -Format "dd/MM/yyyy à HH:mm"

$total    = $tickets.Count
$ouverts  = ($tickets | Where-Object { $_.Statut -eq "Ouvert" }).Count
$enCours  = ($tickets | Where-Object { $_.Statut -eq "En cours" }).Count
$resolus  = ($tickets | Where-Object { $_.Statut -eq "Résolu" }).Count
$fermes   = ($tickets | Where-Object { $_.Statut -eq "Fermé" }).Count
$critical = ($tickets | Where-Object { $_.Priorite -eq "Critical" }).Count
$high     = ($tickets | Where-Object { $_.Priorite -eq "High" }).Count

$rows = ""
foreach ($t in $tickets) {
    $priorityColor = switch ($t.Priorite) {
        "Critical" { "#d83b01" }
        "High"     { "#e8a838" }
        "Medium"   { "#0078d4" }
        "Low"      { "#107c10" }
    }
    $statutColor = switch ($t.Statut) {
        "Ouvert"   { "#d83b01" }
        "En cours" { "#e8a838" }
        "Résolu"   { "#107c10" }
        "Fermé"    { "#666666" }
    }
    $rows += "<tr>
        <td><strong>#$($t.TicketID)</strong></td>
        <td>$($t.Titre)</td>
        <td><span class='badge' style='background:$priorityColor'>$($t.Priorite)</span></td>
        <td><span class='badge' style='background:$statutColor'>$($t.Statut)</span></td>
        <td>$($t.Technicien)</td>
        <td>$($t.Demandeur)</td>
        <td>$($t.DateCreation)</td>
    </tr>"
}

$html = @"
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>IT Helpdesk Report</title>
    <style>
        body { font-family: Segoe UI, sans-serif; background: #f4f6f9; padding: 20px; margin: 0; }
        h1 { color: #0078d4; }
        .subtitle { color: #666; font-size: 14px; margin-bottom: 30px; }
        .cards { display: flex; gap: 15px; margin-bottom: 30px; flex-wrap: wrap; }
        .card { background: white; border-radius: 8px; padding: 15px 25px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); min-width: 120px; }
        .card h2 { font-size: 32px; margin: 0; color: #0078d4; }
        .card p { margin: 5px 0 0; color: #666; font-size: 13px; }
        .card.red h2 { color: #d83b01; }
        .card.orange h2 { color: #e8a838; }
        .card.green h2 { color: #107c10; }
        .card.gray h2 { color: #666; }
        table { width: 100%; border-collapse: collapse; background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        th { background: #0078d4; color: white; padding: 12px 15px; text-align: left; font-size: 13px; }
        td { padding: 10px 15px; border-bottom: 1px solid #eee; font-size: 13px; }
        tr:hover { background: #f0f4ff; }
        .badge { padding: 3px 10px; border-radius: 12px; font-size: 11px; font-weight: bold; color: white; }
        .footer { margin-top: 30px; color: #999; font-size: 12px; }
    </style>
</head>
<body>
    <h1>🎫 IT Helpdesk Report</h1>
    <p class="subtitle">Généré le $dateGeneration</p>
    <div class="cards">
        <div class="card"><h2>$total</h2><p>Total tickets</p></div>
        <div class="card red"><h2>$ouverts</h2><p>Ouverts</p></div>
        <div class="card orange"><h2>$enCours</h2><p>En cours</p></div>
        <div class="card green"><h2>$resolus</h2><p>Résolus</p></div>
        <div class="card gray"><h2>$fermes</h2><p>Fermés</p></div>
        <div class="card red"><h2>$critical</h2><p>Critical</p></div>
        <div class="card orange"><h2>$high</h2><p>High</p></div>
    </div>
    <table>
        <tr><th>#</th><th>Titre</th><th>Priorité</th><th>Statut</th><th>Technicien</th><th>Demandeur</th><th>Date création</th></tr>
        $rows
    </table>
    <p class="footer">IT-Helpdesk-Simulator — Riki Kamgang | linkedin.com/in/rikikamgang</p>
</body>
</html>
"@

if (-not (Test-Path (Split-Path $OutputHtml))) { New-Item -ItemType Directory -Path (Split-Path $OutputHtml) | Out-Null }
$html | Out-File -FilePath $OutputHtml -Encoding UTF8
Write-Host "✅ Rapport généré : $OutputHtml" -ForegroundColor Green
Start-Process $OutputHtml
