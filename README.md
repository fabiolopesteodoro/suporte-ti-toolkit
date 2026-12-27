# 🛠️ Suporte TI Toolkit

> Ferramentas práticas de PowerShell para analistas de Suporte Técnico N1/N2 diagnosticarem e resolverem os chamados mais comuns do dia a dia — rápido, com segurança e sem achismo.

![PowerShell](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE?logo=powershell&logoColor=white)
![Windows](https://img.shields.io/badge/Windows-10%20%7C%2011-0078D6?logo=windows&logoColor=white)
![Suporte N1/N2](https://img.shields.io/badge/Suporte-N1%20%2F%20N2-success)

Criado por **Fabio Teodoro**, Analista de Suporte Técnico N1/N2 — Microsoft 365, Microsoft Intune, CyberArk, VPN, Salesforce e Cloud AWS.

## Por que este projeto?

Quem trabalha com suporte sabe: metade do tempo do chamado vai embora coletando informação básica — *"qual é o IP da máquina? quanto de memória tem? o disco está cheio? a rede responde?"*.

Este toolkit automatiza essa coleta e os reparos mais frequentes, para o analista ir direto ao ponto.

## O que tem aqui

| Script | O que faz |
| --- | --- |
| [`scripts/Get-PCHealth.ps1`](scripts/Get-PCHealth.ps1) | Raio-X completo da máquina: CPU, memória, disco, tempo ligado, IP, gateway, DNS e teste de conectividade |
| [`scripts/Repair-Network.ps1`](scripts/Repair-Network.ps1) | Reparo de rede em etapas: limpa DNS, renova IP e testa a conexão |
| [`scripts/Clear-TempSafe.ps1`](scripts/Clear-TempSafe.ps1) | Limpeza segura de arquivos temporários, mostrando quanto espaço foi liberado |
| [`scripts/Get-StartupReport.ps1`](scripts/Get-StartupReport.ps1) | Lista o que inicia com o Windows — o vilão clássico do PC lento |

E ainda:

- 📋 [`docs/checklist-atendimento.md`](docs/checklist-atendimento.md) — checklist de atendimento N1/N2, do primeiro contato ao fechamento do chamado
- 🌐 [`index.html`](index.html) — checklist interativo de diagnóstico (abra no navegador)

## Como usar

1. Abra o **PowerShell** (para os reparos, execute como Administrador).
2. Rode o script desejado:

```powershell
.\scripts\Get-PCHealth.ps1
```

> Se o Windows bloquear a execução, libere só para a sessão atual:
> `Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass`

## Segurança

- Nenhum script apaga documentos do usuário.
- A limpeza mexe apenas em pastas temporárias do sistema e do perfil.
- Os reparos pedem confirmação antes de alterar qualquer configuração.

## Autor

**Fabio Teodoro** — Suporte Técnico N1/N2 | Microsoft 365 · Intune · CyberArk · VPN · Salesforce · Cloud AWS

[![LinkedIn](https://img.shields.io/badge/LinkedIn-fabio--teodoro--ti-0A66C2?logo=linkedin&logoColor=white)](https://www.linkedin.com/in/fabio-teodoro-ti)
[![GitHub](https://img.shields.io/badge/GitHub-fabiolopesteodoro-181717?logo=github&logoColor=white)](https://github.com/fabiolopesteodoro)
