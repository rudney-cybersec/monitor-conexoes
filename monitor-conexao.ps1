# ===================================================
# Monitor de Conexões por País + Alertas
# Autor: Rudney
# ===================================================

Add-Type -AssemblyName System.Windows.Forms

#Pais alvo (para analise normal)
$PaisAlvo = "Brazil"

# Lista de paises considerados suspeitos
$PaisesSuspeitos = @("Russia", "China", "North Korea", "Iran", "Israel")

# Caminho do log
$LogPath = "$env:USERPROFILE\conexoes_suspeitas.log"

function Get-IPCountry {
    param (
        [string]$IP
    )
    try {
        $url = "http://ip-api.com/json/$IP"
        $res = Invoke-RestMethod -Uri $url -Method GET -ErrorAction Stop
        return $res.country
    }
    catch {
        return "Desconhecido"
    }
    
}
function Show-Alert {
    param([string]$Mensagem)

    [System.Windows.Forms.MessageBox]::Show(
        $Mensagem,
        "⚠️ Alerta de Conexão Suspeita",
        [System.Windows.Forms.MessageBoxButtons]::OK,
        [System.Windows.Forms.MessageBoxIcon]::Warning
    )
}

Write-Host "🔎 Verificando conexões de rede..." -ForegroundColor Cyan

$conexoes = Get-NetTCPConnection | Where-Object { $_.RemoteAddress -notlike "0.0.0.0" }

$resultados = foreach ($c in $conexoes) {

    $proc = Get-Process -Id $c.OwningProcess -ErrorAction SilentlyContinue
    $pais = Get-IPCountry $c.RemoteAddress

    $obj = [PSCustomObject]@{
        Processo       = $proc.ProcessName
        PID            = $c.OwningProcess
        IP_Remoto      = $c.RemoteAddress
        Porta_Remota   = $c.RemotePort
        Estado         = $c.State
        Pais           = $pais
    }

    # Se o país estiver na lista suspeita → alerta
    if ($PaisesSuspeitos -contains $pais) {
        $msg = "Conexão suspeita detectada:`nProcesso: $($proc.ProcessName)`nIP: $($c.RemoteAddress)`nPaís: $pais"
        Show-Alert $msg
        Add-Content -Path $LogPath -Value "$(Get-Date) - $msg"
    }

    $obj
}

Write-Host "`n🌍 Conexões do país alvo ($PaisAlvo):" -ForegroundColor Green
$resultados | Where-Object { $_.Pais -eq $PaisAlvo } | Format-Table -AutoSize

