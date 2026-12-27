<#
.SYNOPSIS
    Raio-X completo da maquina para atendimento de suporte N1/N2.
.DESCRIPTION
    Coleta CPU, memoria, disco, tempo ligado, rede (IP, gateway, DNS)
    e testa a conectividade. Ideal para colar no chamado.
.EXAMPLE
    .\Get-PCHealth.ps1
#>

$ErrorActionPreference = 'SilentlyContinue'

Write-Host "`n===== RAIO-X DA MAQUINA =====" -ForegroundColor Cyan
Write-Host "Computador : $env:COMPUTERNAME"
Write-Host "Usuario    : $env:USERNAME"
Write-Host "Data/hora  : $(Get-Date -Format 'dd/MM/yyyy HH:mm')"

$os = Get-CimInstance Win32_OperatingSystem
$uptime = (Get-Date) - $os.LastBootUpTime
Write-Host "`n--- Sistema ---" -ForegroundColor Yellow
Write-Host "Windows    : $($os.Caption) (build $($os.BuildNumber))"
Write-Host "Ligado ha  : $($uptime.Days)d $($uptime.Hours)h $($uptime.Minutes)min"

$cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
$ramTotal = [math]::Round($os.TotalVisibleMemorySize / 1MB, 1)
$ramLivre = [math]::Round($os.FreePhysicalMemory / 1MB, 1)
$ramUso = [math]::Round((1 - $ramLivre / $ramTotal) * 100)
Write-Host "`n--- Hardware ---" -ForegroundColor Yellow
Write-Host "CPU        : $($cpu.Name.Trim())"
Write-Host "Uso de CPU : $($cpu.LoadPercentage)%"
Write-Host "Memoria    : $ramTotal GB total | $ramLivre GB livre ($ramUso% em uso)"

Write-Host "`n--- Discos ---" -ForegroundColor Yellow
Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" | ForEach-Object {
    $total = [math]::Round($_.Size / 1GB, 1)
    $livre = [math]::Round($_.FreeSpace / 1GB, 1)
    $uso = [math]::Round((1 - $livre / $total) * 100)
    $alerta = if ($uso -ge 90) { '  <-- ATENCAO: disco quase cheio!' } else { '' }
    Write-Host "Disco $($_.DeviceID)   : $total GB total | $livre GB livre ($uso% em uso)$alerta"
}

Write-Host "`n--- Rede ---" -ForegroundColor Yellow
$rede = Get-NetIPConfiguration | Where-Object { $_.IPv4DefaultGateway } | Select-Object -First 1
if ($rede) {
    Write-Host "Adaptador  : $($rede.InterfaceAlias)"
    Write-Host "IP         : $($rede.IPv4Address.IPAddress)"
    Write-Host "Gateway    : $($rede.IPv4DefaultGateway.NextHop)"
    Write-Host "DNS        : $($rede.DNSServer.ServerAddresses -join ', ')"
} else {
    Write-Host "Nenhuma conexao de rede ativa encontrada!" -ForegroundColor Red
}

Write-Host "`n--- Conectividade ---" -ForegroundColor Yellow
foreach ($alvo in @('8.8.8.8', 'www.google.com')) {
    $ok = Test-Connection -ComputerName $alvo -Count 2 -Quiet
    $status = if ($ok) { 'OK' } else { 'FALHOU' }
    Write-Host "Ping $alvo : $status"
}

Write-Host "`n===== FIM DO RAIO-X =====`n" -ForegroundColor Cyan
