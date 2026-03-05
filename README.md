# 🔥 Monitor de Conexões por País (PowerShell)

Ferramenta de monitoramento de conexões de rede desenvolvida em PowerShell, com foco em **cibersegurança**, **detecção de anomalias** e **resposta rápida a ameaças**.

---

## 🛡️ Objetivo

Este script identifica conexões de rede ativas, correlaciona cada IP remoto com seu país de origem e alerta o usuário quando uma conexão é estabelecida com países considerados de **alto risco**.

Ideal para:
- Analistas SOC  
- Blue Teams  
- Pentesters defensivos  
- Entusiastas de segurança que querem visibilidade sobre o tráfego da própria máquina  

---

## ⚙️ Funcionalidades

- Coleta conexões TCP ativas  
- Associa cada conexão ao processo responsável  
- Consulta geolocalização do IP via API pública  
- Filtra por país desejado  
- **Gera alertas visuais no Windows** para conexões suspeitas  
- **Registra logs automáticos** em arquivo  
- Código simples, limpo e fácil de adaptar  

---

## 🚨 Alertas de Segurança

O script dispara um alerta quando identifica conexões vindas de países listados como suspeitos, como:

- Russia  
- China  
- North Korea  
- Iran  

A lista pode ser editada conforme sua política interna.

---

## 📦 Como usar

1. Baixe o script `monitor.ps1`  
2. Execute no PowerShell com permissões adequadas  
3. Monitore alertas e logs gerados automaticamente  

---

## 📄 Log de Conexões Suspeitas

O script cria um arquivo:
C:\Users\SEU_USUARIO\conexoes_suspeitas.log


Cada entrada contém:
- Data e hora  
- Processo  
- IP remoto  
- País de origem  

---

## 🧩 Dependências

- Windows 10/11  
- PowerShell 5+  
- Acesso à internet para consulta de IPs  
- Git (opcional, para versionamento)  

---

## 🤝 Contribuições

Pull requests são bem-vindos!  
Sugestões de melhorias, novas features e correções são sempre apreciadas.

---

## 🔐 Aviso de Segurança

Este projeto é destinado a fins educacionais e de monitoramento legítimo.  
Não utilize para atividades maliciosas ou invasivas.
