<#
.SYNOPSIS
Instala ou atualiza o Pet Racer em Rust, só para o seu usuário, sem pedir administrador.
.DESCRIPTION
Procura o Pet Racer original no computador, baixa a última versão, confere a soma SHA-256, instala em
%LOCALAPPDATA%\Programs\Pet Racer Rust (uma pasta sua, sem administrador) e cria os atalhos. Não muda nenhuma configuração do Windows.
Para desinstalar, use o atalho "Desinstalar Pet Racer em Rust", no menu Iniciar. Seu progresso fica guardado.
#>
param(
    # Pasta do Pet Racer original, se ele não for achado sozinho.
    [string]$Dados,
    # Usado nos testes: carrega as funções sem instalar nada.
    [switch]$SoFuncoes
)

$PetRacer = @{
    Repositorio = 'PizzaGalaticaHD/pet-racer-rust'
    Pacote      = 'pet-racer-windows.zip'
    Ficha       = 'versao.json'
    Arquivos    = 'pet-racer.exe', 'LEIA-ME.txt', 'LICENCAS-DE-TERCEIROS.txt'
}

# Aceita a pasta Data ou qualquer pasta acima dela (até a da instalação). Devolve a Data, ou nada.
function Find-PastaData([string]$Pasta) {
    $Pasta = "$Pasta".Trim().Trim('"', "'").Trim()
    if (-not $Pasta) { return }
    foreach ($fim in '', '\Data', '\game\Data', '\Pet Racer\game\Data', '\Pet Racer\Pet Racer\game\Data') {
        $p = $Pasta.TrimEnd('\') + $fim
        try {
            # Uma unidade que não existe ou um nome inválido é só "não é aqui".
            if ((Test-Path -LiteralPath "$p\Levels\Las1\Track.map" -PathType Leaf -ErrorAction Stop) -and
                (Test-Path -LiteralPath "$p\Meshes" -PathType Container -ErrorAction Stop)) {
                return (Get-Item -LiteralPath $p).FullName.TrimEnd('\')
            }
        } catch { continue }
    }
}

# Lugares em que o jogo original costuma estar.
function Get-LugaresDoJogo {
    $env:PETRACER_DATA
    foreach ($r in 'HKLM:\SOFTWARE\WOW6432Node', 'HKLM:\SOFTWARE', 'HKCU:\SOFTWARE') {
        Get-ItemProperty "$r\Microsoft\Windows\CurrentVersion\Uninstall\*" -ErrorAction SilentlyContinue |
            Where-Object { $_.DisplayName -match '^Pet ?Racer$' } | ForEach-Object {
                $_.InstallLocation
                if ("$($_.UninstallString)" -match '^"?([a-z]:\\[^"]+)\\[^\\"]+\.exe') { $Matches[1] }
            }
    }
    foreach ($b in ${env:ProgramFiles(x86)}, $env:ProgramFiles, 'C:\Games', 'C:\Jogos', 'C:', 'D:\Games', 'D:\Jogos', 'D:') {
        if ($b) { "$b\Pet Racer"; "$b\Techland\Pet Racer" }
    }
}

function Find-JogoOriginal([string[]]$Lugares) {
    foreach ($l in $Lugares) { $d = Find-PastaData $l; if ($d) { return $d } }
}

# Pergunta a pasta até receber uma boa. Enter vazio desiste.
function Read-PastaDoJogo([scriptblock]$Perguntar = { Read-Host 'Pasta do Pet Racer original (ou só Enter para sair)' }) {
    Write-Host ''
    Write-Host 'Não achei o Pet Racer original neste computador.' -ForegroundColor Yellow
    Write-Host 'Este projeto precisa dele: as pistas, os animais e as músicas vêm da sua cópia do jogo.'
    Write-Host '  - Se ele ainda não está instalado, instale-o e rode este instalador de novo.'
    Write-Host '  - Se já está, arraste a pasta dele para esta janela (ou cole o caminho) e aperte Enter.'
    while ($true) {
        $r = & $Perguntar
        if (-not "$r".Trim()) { return }
        $d = Find-PastaData $r
        if ($d) { return $d }
        Write-Host 'Não é essa: lá dentro precisa haver a pasta "Data", com a pasta "Levels". Tente outra.' -ForegroundColor Yellow
    }
}

# Lê o versao.json do Release. Recusa um arquivo que não tenha o formato combinado.
function Read-Ficha([string]$Arquivo) {
    try { $f = [IO.File]::ReadAllText($Arquivo) | ConvertFrom-Json } catch { $f = $null }
    if (-not $f -or "$($f.versao)" -notmatch '^\d+\.\d+\.\d+$' -or $f.zip.nome -cne $PetRacer.Pacote -or
        "$($f.zip.sha256)" -notmatch '^[0-9a-f]{64}$' -or -not ($f.zip.tamanho -gt 0)) { throw 'a ficha da versão publicada está com defeito. Nada foi instalado' }
    $f
}

# Confere o tamanho e a soma do pacote com a ficha.
function Test-Pacote([string]$Arquivo, $Ficha) {
    (Get-Item -LiteralPath $Arquivo).Length -eq $Ficha.zip.tamanho -and
        (Get-FileHash -LiteralPath $Arquivo -Algorithm SHA256).Hash -eq $Ficha.zip.sha256
}

function New-Atalho([string]$Arquivo, [string]$Programa, [string]$Argumentos, [string]$Pasta, [string]$Descricao) {
    $a = (New-Object -ComObject WScript.Shell).CreateShortcut($Arquivo)
    $a.TargetPath = $Programa; $a.Arguments = $Argumentos; $a.WorkingDirectory = $Pasta; $a.Description = $Descricao
    $a.Save()
}

# Tira só o que o instalador pôs. O progresso, em "Jogos Salvos", não é tocado. Este texto é gravado na pasta do jogo.
function Remove-PetRacer {
    param([string]$Pasta, [string[]]$Arquivos, [string[]]$Atalhos)
    $ErrorActionPreference = 'Stop'
    try {
        foreach ($a in $Arquivos) { $p = Join-Path $Pasta $a; if (Test-Path -LiteralPath $p) { Remove-Item -LiteralPath $p } }
    } catch {
        Write-Host "Não consegui apagar um arquivo. Feche o jogo e tente de novo. ($($_.Exception.Message))" -ForegroundColor Red
        return
    }
    foreach ($a in $Atalhos) { if (Test-Path -LiteralPath $a) { Remove-Item -LiteralPath $a } }
    if ((Test-Path -LiteralPath $Pasta) -and -not (Get-ChildItem -LiteralPath $Pasta -Force)) { Remove-Item -LiteralPath $Pasta }
    Write-Host 'O Pet Racer em Rust foi desinstalado.' -ForegroundColor Green
    Write-Host 'Seu progresso continua em "Jogos Salvos\Pet Racer Rust", e o jogo original não foi tocado.'
}

# Instala um pacote já baixado e conferido.
function Install-Pacote {
    param([string]$Zip, [string]$Destino, [string]$Dados, [string]$AreaDeTrabalho, [string]$MenuIniciar)
    $tmp = Join-Path ([IO.Path]::GetTempPath()) ('pet-racer-' + [guid]::NewGuid())
    try {
        Expand-Archive -LiteralPath $Zip -DestinationPath $tmp
        foreach ($a in $PetRacer.Arquivos) { if (-not (Test-Path -LiteralPath (Join-Path $tmp $a) -PathType Leaf)) { throw "o pacote está incompleto: falta $a" } }
        $null = New-Item -ItemType Directory -Force $Destino, $AreaDeTrabalho, $MenuIniciar
        try { foreach ($a in $PetRacer.Arquivos) { Copy-Item -LiteralPath (Join-Path $tmp $a) -Destination (Join-Path $Destino $a) -Force } }
        catch { throw "não consegui gravar em $Destino. Se o jogo estiver aberto, feche-o e tente de novo. ($($_.Exception.Message))" }
    } finally { if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp -Recurse -Force } }

    $exe = Join-Path $Destino 'pet-racer.exe'
    $jogar = 'Pet Racer em Rust.lnk'; $tirar = Join-Path $MenuIniciar 'Desinstalar Pet Racer em Rust.lnk'
    $atalhos = (Join-Path $AreaDeTrabalho $jogar), (Join-Path $MenuIniciar $jogar)
    foreach ($a in $atalhos) { New-Atalho $a $exe "--dados `"$Dados`"" $Destino 'Pet Racer em Rust' }

    # O desinstalador leva a lista exata do que foi posto aqui.
    $q = { param($l) ($l | ForEach-Object { "'" + [Management.Automation.Language.CodeGeneration]::EscapeSingleQuotedStringContent($_) + "'" }) -join ', ' }
    # Os dois últimos são os nomes que o jogo pode deixar ao trocar o próprio programa.
    $todos = @($PetRacer.Arquivos) + 'desinstalar.ps1', 'pet-racer.novo.exe', 'pet-racer.antigo.exe'
    $texto = "function Remove-PetRacer {${function:Remove-PetRacer}}`r`n" +
        "Remove-PetRacer -Pasta $(& $q $Destino) -Arquivos $(& $q $todos) -Atalhos $(& $q (@($atalhos) + $tirar))`r`n" +
        "if (-not `$SemPausa) { `$null = Read-Host 'Aperte Enter para fechar' }`r`n"
    $des = Join-Path $Destino 'desinstalar.ps1'
    [IO.File]::WriteAllText($des, $texto, (New-Object Text.UTF8Encoding $true))
    $cmd = "& ([scriptblock]::Create([IO.File]::ReadAllText($(& $q $des))))"
    New-Atalho $tirar "$env:SystemRoot\System32\WindowsPowerShell\v1.0\powershell.exe" "-NoProfile -Command `"$cmd`"" $env:SystemRoot 'Tira o programa e deixa o seu progresso'
}

function Install-PetRacer([string]$Dados) {
    $ErrorActionPreference = 'Stop'
    $ProgressPreference = 'SilentlyContinue'   # a barra do PowerShell antigo deixa o download muito lento
    Write-Host 'Pet Racer em Rust - projeto de fã, não oficial' -ForegroundColor Cyan
    if (-not [Environment]::Is64BitOperatingSystem) { throw 'é preciso um Windows de 64 bits' }

    $data = if ($Dados) { Find-PastaData $Dados } else { Find-JogoOriginal (Get-LugaresDoJogo) }
    if (-not $data) { $data = Read-PastaDoJogo }
    if (-not $data) { Write-Host 'Nada foi instalado. Quando tiver o jogo original, rode este instalador de novo.'; return }
    Write-Host "Jogo original: $data"

    $base = "https://github.com/$($PetRacer.Repositorio)/releases"
    $tmp = Join-Path ([IO.Path]::GetTempPath()) ('pet-racer-baixa-' + [guid]::NewGuid())
    $null = New-Item -ItemType Directory $tmp
    try {
        $zip = Join-Path $tmp $PetRacer.Pacote; $json = Join-Path $tmp $PetRacer.Ficha
        $falha = 'não consegui baixar. Confira a internet e tente de novo.'
        try { Invoke-WebRequest "$base/latest/download/$($PetRacer.Ficha)" -OutFile $json -UseBasicParsing } catch { throw "$falha ($($_.Exception.Message))" }
        $ficha = Read-Ficha $json
        Write-Host "Baixando a versão $($ficha.versao)..."
        # Pela etiqueta, e não por "latest": a ficha e o pacote são sempre da mesma versão.
        try { Invoke-WebRequest "$base/download/v$($ficha.versao)/$($PetRacer.Pacote)" -OutFile $zip -UseBasicParsing } catch { throw "$falha ($($_.Exception.Message))" }
        if (-not (Test-Pacote $zip $ficha)) { throw 'o arquivo baixado não confere com a soma publicada. Nada foi instalado; tente de novo' }
        Write-Host 'Download conferido.'
        $destino = Join-Path ([Environment]::GetFolderPath('LocalApplicationData')) 'Programs\Pet Racer Rust'
        Install-Pacote -Zip $zip -Destino $destino -Dados $data -AreaDeTrabalho ([Environment]::GetFolderPath('Desktop')) -MenuIniciar ([Environment]::GetFolderPath('Programs'))
    } finally { Remove-Item -LiteralPath $tmp -Recurse -Force }
    Write-Host 'Pronto! Abra "Pet Racer em Rust" na área de trabalho ou no menu Iniciar.' -ForegroundColor Green
}

if (-not $SoFuncoes) {
    try { Install-PetRacer $Dados }
    catch { Write-Host "A instalação parou: $($_.Exception.Message)" -ForegroundColor Red }
}
