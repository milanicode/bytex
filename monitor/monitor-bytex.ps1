<#
  Monitor de issues da Bytex (BYTEX-TRADE/bytex)
  Roda no PC do Renan, sem IA e sem gastar tokens.

  Uso (PowerShell):
    powershell -ExecutionPolicy Bypass -File .\monitor-bytex.ps1
    powershell -ExecutionPolicy Bypass -File .\monitor-bytex.ps1 -NtfyTopic meu-topico-secreto
    powershell -ExecutionPolicy Bypass -File .\monitor-bytex.ps1 -AutoClaim

  Requisito: GitHub CLI (gh) instalado e logado (gh auth login).
#>
param(
  [int]$IntervalSeconds = 15,                  # intervalo entre checagens
  [string]$Pattern = '\bsandbox\b|Bytex\.Indicators|good first issue',  # issues oficiais: sandbox ou indicador
  [string[]]$MaintainerRoles = @('OWNER','MEMBER','COLLABORATOR'),  # AutoClaim so em issue da equipe da Bytex
  [string]$NtfyTopic = '',                     # opcional: topico do app ntfy para push no celular
  [switch]$AutoClaim,                          # se ligado, comenta o pedido de atribuicao na issue
  [string]$ClaimText = "Hi! I'd like to work on this one. Could you please assign it to me? Thanks!",
  [string]$Repo = 'BYTEX-TRADE/bytex',
  [string]$SignalRepo = 'milanicode/bytex',    # PR de sinal que acorda o Claude
  [int]$SignalPr = 1
)

$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$token = (& gh auth token 2>$null)
if (-not $token) { Write-Host 'gh nao esta logado. Rode: gh auth login' -ForegroundColor Red; exit 1 }
$headers = @{ Authorization = "Bearer $token"; Accept = 'application/vnd.github+json'; 'User-Agent' = 'issue-monitor' }
$logFile = Join-Path $PSScriptRoot 'monitor-bytex.log'

function Log($msg) {
  $line = "{0:yyyy-MM-dd HH:mm:ss}  {1}" -f (Get-Date), $msg
  Write-Host $line
  Add-Content -Path $logFile -Value $line
}

function Comment($repo, $number, $body) {
  $json = @{ body = $body } | ConvertTo-Json
  Invoke-RestMethod -Method Post -Uri "https://api.github.com/repos/$repo/issues/$number/comments" `
    -Headers $headers -Body ([Text.Encoding]::UTF8.GetBytes($json)) -ContentType 'application/json' | Out-Null
}

function Push($msg) {
  if ($NtfyTopic) {
    try { Invoke-RestMethod -Method Post -Uri "https://ntfy.sh/$NtfyTopic" -Body ([Text.Encoding]::UTF8.GetBytes($msg)) -Headers @{ Priority = 'urgent'; Title = 'ISSUE OUT - Bytex' } | Out-Null }
    catch { Log "falha no push ntfy: $($_.Exception.Message)" }
  }
}

function Get-Issues {
  $url = "https://api.github.com/repos/$Repo/issues?state=open&sort=created&direction=desc&per_page=30"
  $items = Invoke-RestMethod -Uri $url -Headers $headers
  return @($items | Where-Object { -not $_.pull_request })
}

# Linha de base: tudo que ja existe agora nao dispara alerta
$seen = @{}
# Excecao: issue oficial da equipe ainda sem dono (pode ter saido com o PC desligado) entra na fila
function Is-Team($i) { ($MaintainerRoles -contains $i.author_association) -or ($i.user.login -match '(?i)bytex') }
foreach ($i in Get-Issues) {
  $labelsB = ($i.labels | ForEach-Object { $_.name }) -join ', '
  $pending = (Is-Team $i) -and ("$($i.title) $labelsB $($i.body)" -match $Pattern) -and (@($i.assignees).Count -eq 0)
  if (-not $pending) { $seen[[int]$i.number] = $true }
}

function Already-Claimed($n) {
  try {
    $c = Invoke-RestMethod -Uri "https://api.github.com/repos/$Repo/issues/$n/comments?per_page=100" -Headers $headers
    return @($c | Where-Object { $_.user.login -eq $Me }).Count -gt 0
  } catch { return $false }
}
$Me = (Invoke-RestMethod -Uri 'https://api.github.com/user' -Headers $headers).login
Log "Monitor iniciado. $($seen.Count) issues abertas ja conhecidas. Padrao: '$Pattern'. Intervalo: ${IntervalSeconds}s. AutoClaim: $AutoClaim"

# Teste do canal de sinal (confirma que o Claude recebe o aviso)
try { Comment $SignalRepo $SignalPr "Monitor iniciado em $(Get-Date -Format 'yyyy-MM-dd HH:mm'). Padrao: '$Pattern'. (teste do canal, nenhuma acao necessaria)"; Log 'Teste do canal de sinal enviado.' }
catch { Log "Falha ao comentar no PR de sinal: $($_.Exception.Message)" }

$claimed = @{ sandbox = $false; indicator = $false }
# Lembra pedidos feitos antes de um reinicio: confere as issues oficiais (abertas e fechadas) em que ja comentamos
try {
  $all = Invoke-RestMethod -Uri "https://api.github.com/repos/$Repo/issues?state=all&labels=good%20first%20issue&per_page=100" -Headers $headers
  foreach ($o in @($all | Where-Object { -not $_.pull_request -and (Is-Team $_) })) {
    $lb = ($o.labels | ForEach-Object { $_.name }) -join ', '
    if ("$($o.title) $lb $($o.body)" -notmatch $Pattern) { continue }
    $t = if ("$($o.title)" -match '(?i)sandbox') { 'sandbox' } else { 'indicator' }
    if (-not $claimed[$t] -and (Already-Claimed ([int]$o.number))) { $claimed[$t] = $true; Log "Pedido anterior encontrado na #$($o.number) (trilha $t)." }
  }
} catch { Log "Nao consegui conferir pedidos anteriores: $($_.Exception.Message)" }
$errors = 0
while ($true) {
  Start-Sleep -Seconds $IntervalSeconds
  try {
    $issues = Get-Issues
    $errors = 0
    # Linha de checagem so na janela (nao vai para o log, para nao crescer)
    Write-Host ("{0:HH:mm:ss}  checagem ok ({1} issues abertas recentes)" -f (Get-Date), $issues.Count) -ForegroundColor DarkGray
  } catch {
    $errors++
    Log "erro na consulta ($errors): $($_.Exception.Message)"
    if ($errors -ge 5) { Start-Sleep -Seconds 120 }
    continue
  }

  foreach ($i in $issues) {
    $n = [int]$i.number
    if ($seen.ContainsKey($n)) { continue }
    $seen[$n] = $true
    $labels = ($i.labels | ForEach-Object { $_.name }) -join ', '
    Log "Nova issue #${n}: $($i.title) [$labels] por $($i.user.login) ($($i.author_association))"

    $isTeam = Is-Team $i
    $isMatch = "$($i.title) $labels $($i.body)" -match $Pattern
    if (-not $isTeam -and -not $isMatch) { continue }   # bug reports de participantes: ignora

    if (-not ($isTeam -and $isMatch)) {
      # So um dos criterios: avisa o Claude para avaliar, sem pedir atribuicao
      $why = if ($isTeam) { 'issue da equipe sem o padrao' } else { 'padrao em issue de participante' }
      Log ">>> Para avaliar ($why): #$n  $($i.html_url)"
      try { Comment $SignalRepo $SignalPr "PARA AVALIAR #$n ($why, sem AutoClaim)`n`n**$($i.title)**`n$($i.html_url)`n`nLabels: $labels`nAutor: $($i.user.login) ($($i.author_association))" } catch { Log "Falha ao sinalizar: $($_.Exception.Message)" }
      continue
    }

    # Uma vaga por trilha ("One person may claim one issue"): 1 indicador e 1 sandbox
    $track = if ("$($i.title)" -match '(?i)sandbox') { 'sandbox' } else { 'indicator' }
    if (Already-Claimed $n) { $claimed[$track] = $true; Log "Ja havia pedido na #$n; nao comenta de novo." }
    $doClaim = $AutoClaim -and -not $claimed[$track]
    if ($doClaim) { $claimed[$track] = $true }

    Log ">>> ISSUE DE INTERESSE ($track): #$n  $($i.html_url)"
    1..5 | ForEach-Object { [console]::Beep(1200, 400) }

    if ($doClaim) {
      try { Comment $Repo $n $ClaimText; Log "Pedido de atribuicao comentado na #$n." }
      catch { Log "Falha ao comentar na #${n}: $($_.Exception.Message)" }
    }

    Push "Issue #${n}: $($i.title) $($i.html_url)"

    $signal = "ISSUE OUT #$n`n`n**$($i.title)**`n$($i.html_url)`n`nLabels: $labels`nAutor: $($i.user.login) ($($i.author_association))`nTrilha: $track`nPedido de atribuicao feito: $doClaim"
    try { Comment $SignalRepo $SignalPr $signal; Log 'Claude sinalizado no PR de sinal.' }
    catch { Log "Falha ao sinalizar o Claude: $($_.Exception.Message)" }
  }
}
