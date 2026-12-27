<#
.SYNOPSIS
    Lista os programas que iniciam com o Windows.
.DESCRIPTION
    O classico "PC lento ao ligar" quase sempre e excesso de programas
    na inicializacao. Este relatorio mostra o que esta ligando junto
    com o Windows para o analista decidir o que desativar.
.EXAMPLE
    .\Get-StartupReport.ps1
#>

Write-Host "`n===== PROGRAMAS NA INICIALIZACAO =====" -ForegroundColor Cyan

$itens = Get-CimInstance Win32_StartupCommand |
    Select-Object Name, Command, Location |
    Sort-Object Name

$itens | Format-Table -AutoSize -Wrap

Write-Host "Total: $($itens.Count) itens iniciando com o Windows."
Write-Host "Para desativar: Ctrl+Shift+Esc > Inicializar > clique com o botao direito > Desabilitar."
Write-Host "Nao desative antivirus, drivers nem ferramentas corporativas (Intune, VPN, etc.).`n"
