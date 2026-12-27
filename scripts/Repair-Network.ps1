<#
.SYNOPSIS
    Reparo de rede em etapas para chamados de "sem internet".
.DESCRIPTION
    Limpa o cache de DNS, renova o endereco IP e testa a conexao.
    Pede confirmacao antes de cada etapa que altera configuracao.
    Execute o PowerShell como Administrador.
.EXAMPLE
    .\Repair-Network.ps1
#>

function Confirmar($mensagem) {
    $resposta = Read-Host "$mensagem (S/N)"
    return $resposta -match '^[Ss]'
}

Write-Host "`n===== REPARO DE REDE =====" -ForegroundColor Cyan

Write-Host "`n[1/4] Testando a conexao atual..." -ForegroundColor Yellow
$antes = Test-Connection -ComputerName '8.8.8.8' -Count 2 -Quiet
Write-Host "Ping 8.8.8.8: $(if ($antes) { 'OK' } else { 'FALHOU' })"
if ($antes) {
    Write-Host "A rede ja responde. Se o problema e um site/sistema especifico, verifique DNS e proxy." -ForegroundColor Green
}

if (Confirmar "`n[2/4] Limpar o cache de DNS?") {
    Clear-DnsClientCache
    Write-Host "Cache de DNS limpo." -ForegroundColor Green
}

if (Confirmar "`n[3/4] Renovar o endereco IP (release/renew)? A conexao cai por alguns segundos.") {
    ipconfig /release | Out-Null
    ipconfig /renew | Out-Null
    Write-Host "IP renovado." -ForegroundColor Green
}

Write-Host "`n[4/4] Testando de novo..." -ForegroundColor Yellow
foreach ($alvo in @('8.8.8.8', 'www.google.com')) {
    $ok = Test-Connection -ComputerName $alvo -Count 2 -Quiet
    Write-Host "Ping $alvo : $(if ($ok) { 'OK' } else { 'FALHOU' })"
}

Write-Host "`nSe ainda falhar: teste outro cabo/Wi-Fi, reinicie o modem e escale para N2 com o resultado deste teste.`n"
