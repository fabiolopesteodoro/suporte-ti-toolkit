<#
.SYNOPSIS
    Limpeza segura de arquivos temporarios.
.DESCRIPTION
    Apaga apenas arquivos das pastas temporarias do Windows e do perfil
    do usuario, mostrando quanto espaco foi liberado. Nao toca em
    documentos, downloads nem na area de trabalho.
.EXAMPLE
    .\Clear-TempSafe.ps1
#>

$pastas = @($env:TEMP, "$env:SystemRoot\Temp", "$env:LOCALAPPDATA\Microsoft\Windows\INetCache")
$totalLiberado = 0

Write-Host "`n===== LIMPEZA SEGURA DE TEMPORARIOS =====" -ForegroundColor Cyan

foreach ($pasta in $pastas) {
    if (-not (Test-Path $pasta)) { continue }
    $arquivos = Get-ChildItem -Path $pasta -Recurse -Force -File -ErrorAction SilentlyContinue
    $tamanho = ($arquivos | Measure-Object -Property Length -Sum).Sum
    $arquivos | Remove-Item -Force -ErrorAction SilentlyContinue
    $liberado = [math]::Round($tamanho / 1MB, 1)
    $totalLiberado += $tamanho
    Write-Host "$pasta : $liberado MB liberados"
}

Write-Host "`nTotal liberado: $([math]::Round($totalLiberado / 1MB, 1)) MB" -ForegroundColor Green
Write-Host "Dica: esvazie tambem a Lixeira e confira a pasta Downloads do usuario.`n"
