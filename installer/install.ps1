# SS2 mods installer / uninstaller (System Shock 2: 25th Anniversary Remaster)
# Used by INSTALL.bat and UNINSTALL.bat. The mod's files sit next to this script in "files\".
param([string]$Mode = "install")
$ErrorActionPreference = "Stop"
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
. (Join-Path $here "mod.ps1")       # $ModName, $ModKpf, $Shared (files shared with the other mod), $Other (the other mod's kpf)

function Say($en, $pt) { Write-Host $en -ForegroundColor Cyan; Write-Host "  $pt" -ForegroundColor DarkGray }
function Fail($en, $pt) { Write-Host ""; Write-Host $en -ForegroundColor Red; Write-Host "  $pt" -ForegroundColor Red; Write-Host ""; Read-Host "Press Enter / Aperte Enter"; exit 1 }

function Test-Game($p) { $p -and (Test-Path (Join-Path $p "SystemShock2Remastered.exe")) }

function Find-Game {
    $c = @()
    # Epic Games
    $man = "$env:ProgramData\Epic\EpicGamesLauncher\Data\Manifests"
    if (Test-Path $man) { Get-ChildItem $man -Filter *.item | ForEach-Object { try { $j = Get-Content $_.FullName -Raw | ConvertFrom-Json; $c += $j.InstallLocation } catch {} } }
    # Steam
    foreach ($k in "HKLM:\SOFTWARE\WOW6432Node\Valve\Steam", "HKCU:\SOFTWARE\Valve\Steam") {
        try { $s = (Get-ItemProperty $k -ErrorAction Stop); $root = if ($s.InstallPath) { $s.InstallPath } else { $s.SteamPath }
              if ($root) { $libs = @($root); $vdf = Join-Path $root "steamapps\libraryfolders.vdf"
                if (Test-Path $vdf) { Select-String -Path $vdf -Pattern '"path"\s+"([^"]+)"' | ForEach-Object { $libs += $_.Matches[0].Groups[1].Value -replace '\\\\', '\' } }
                foreach ($l in $libs) { $sc = Join-Path $l "steamapps\common"; if (Test-Path $sc) { Get-ChildItem $sc -Directory | ForEach-Object { $c += $_.FullName } } } } } catch {}
    }
    # GOG
    foreach ($k in "HKLM:\SOFTWARE\WOW6432Node\GOG.com\Games", "HKLM:\SOFTWARE\GOG.com\Games") {
        if (Test-Path $k) { Get-ChildItem $k | ForEach-Object { try { $c += (Get-ItemProperty $_.PSPath).path } catch {} } }
    }
    # common folders
    foreach ($d in "C:\Program Files\Epic Games", "D:\Epic Games", "C:\GOG Games", "D:\GOG Games") { if (Test-Path $d) { Get-ChildItem $d -Directory | ForEach-Object { $c += $_.FullName } } }
    foreach ($p in $c) { if (Test-Game $p) { return $p } }
    return $null
}

function Pick-Game {
    Add-Type -AssemblyName System.Windows.Forms
    $f = New-Object System.Windows.Forms.FolderBrowserDialog
    $f.Description = "System Shock 2 Remastered folder (with SystemShock2Remastered.exe) / pasta do jogo"
    if ($f.ShowDialog() -eq "OK" -and (Test-Game $f.SelectedPath)) { return $f.SelectedPath }
    return $null
}

$game = Find-Game
if (-not $game) { Say "Could not find the game. Pick its folder." "Nao achei o jogo. Escolha a pasta dele."; $game = Pick-Game }
if (-not $game) { Fail "Game folder not found (it must contain SystemShock2Remastered.exe)." "Pasta do jogo nao encontrada (precisa ter o SystemShock2Remastered.exe)." }
Say "Game: $game" "Jogo: $game"

if (Get-Process SystemShock2Remastered -ErrorAction SilentlyContinue) { Fail "Close the game first." "Feche o jogo antes." }

$cfgDir = Join-Path ([Environment]::GetFolderPath("UserProfile")) "Saved Games\Nightdive Studios\System Shock 2 Remastered"
$camMod = Join-Path $cfgDir "cam_mod.ini"
$kexCfg = Join-Path $cfgDir "kexengine.cfg"
$files = Join-Path (Split-Path -Parent $here) "files"
$entry = "kpf:/mods/$ModKpf"

function Default-CamMod {
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $z = [System.IO.Compression.ZipFile]::OpenRead((Join-Path $game "base.kpf"))
    try { $e = $z.Entries | Where-Object { $_.FullName -eq "defaults/cam_mod.ini" }; $r = New-Object IO.StreamReader($e.Open()); $t = $r.ReadToEnd(); $r.Close(); return $t } finally { $z.Dispose() }
}

if ($Mode -eq "install") {
    # files (a d3d11.dll that is not ours, e.g. ReShade, is kept as d3d11.dll.bak)
    $dll = Join-Path $game "d3d11.dll"
    if ((Test-Path $dll) -and -not (Select-String -Path $dll -Pattern "SS2 Horror Shadows" -SimpleMatch -Quiet)) {
        Copy-Item $dll "$dll.bak" -Force; Say "Your old d3d11.dll was kept as d3d11.dll.bak (another mod, e.g. ReShade)." "Seu d3d11.dll antigo foi guardado como d3d11.dll.bak (outro mod, ex.: ReShade)."
    }
    Get-ChildItem $files -Recurse -File | ForEach-Object {
        $rel = $_.FullName.Substring($files.Length + 1); $dst = Join-Path $game $rel
        # keep the user's own settings
        if ($rel -like "*.ini" -and (Test-Path $dst)) { return }
        New-Item -ItemType Directory -Force (Split-Path $dst) | Out-Null
        Copy-Item $_.FullName $dst -Force
    }
    Say "Files copied." "Arquivos copiados."
    # cam_mod.ini: the mod in the mod list
    New-Item -ItemType Directory -Force $cfgDir | Out-Null
    $t = if (Test-Path $camMod) { Get-Content $camMod -Raw } else { Default-CamMod }
    $lines = $t.TrimEnd() -split "`r?`n"; $done = $false
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -match '^\s*mod_path\s+(.*)$') { $done = $true; if ($lines[$i] -notmatch [regex]::Escape($entry)) { $lines[$i] = $lines[$i].TrimEnd() + "+$entry" } }
    }
    if (-not $done) { $lines += "mod_path kpf:/mods/sshock2ee+kpf:/mods/400+kpf:/mods/shtup+kpf:/mods/scp+kpf:/mods/patch_ext+$entry" }
    Set-Content -Path $camMod -Value ($lines -join "`r`n") -Encoding ASCII
    # the game's Mods menu also keeps a mod_path in cam_user.cfg: the mod goes there too
    $camUser = Join-Path $cfgDir "cam_user.cfg"
    if (Test-Path $camUser) {
        $u = @(Get-Content $camUser)
        for ($i = 0; $i -lt $u.Count; $i++) { if ($u[$i] -match '^\s*mod_path\s' -and $u[$i] -notmatch [regex]::Escape($entry)) { $u[$i] = $u[$i].TrimEnd() + "+$entry" } }
        Set-Content -Path $camUser -Value ($u -join "`r`n") -Encoding ASCII
    }
    Say "Mod enabled (cam_mod.ini)." "Mod ativado (cam_mod.ini)."
    # kexengine.cfg: Direct3D 11 (the shadows and the body camera need it)
    if (Test-Path $kexCfg) {
        $k = Get-Content $kexCfg
        if ($k -match 'r_rhirenderfamily') { $k = $k -replace '^(seta\s+)?r_rhirenderfamily\s+.*$', 'seta r_rhirenderfamily "d3d11"' } else { $k += 'seta r_rhirenderfamily "d3d11"' }
        Set-Content -Path $kexCfg -Value $k -Encoding ASCII
    } else { Set-Content -Path $kexCfg -Value 'seta r_rhirenderfamily "d3d11"' -Encoding ASCII }
    Say "Renderer set to Direct3D 11 (kexengine.cfg)." "Renderizador trocado para Direct3D 11 (kexengine.cfg)."
    # cam_user.cfg: the click channel the body's melee blows use (d3d11.dll counts the clicks into it)
    if ($ModKpf -eq "playerbody") {
        $camUser = Join-Path $cfgDir "cam_user.cfg"
        $u = @(); if (Test-Path $camUser) { $u = @(Get-Content $camUser) }
        if (-not ($u -match '^\s*hl_body_sig\s')) { $u += "hl_body_sig 846213000" }
        # the game's weapon bob moves the hidden first-person arm the body is driven from: kept off
        $u = @($u | Where-Object { $_ -notmatch '^\s*shock_gun_bob_factor\s' }); $u += "shock_gun_bob_factor 0"
        Set-Content -Path $camUser -Value ($u -join "`r`n") -Encoding ASCII
        Write-Host "Weapon bob turned off (Options). / Balanco da arma desligado (Opcoes)." 
    }
    # user.bnd: a key for the head lamp (T, or the first free one of these)
    if ($ModKpf -eq "horrorlights") {
        $bnd = Join-Path $cfgDir "user.bnd"
        if (-not (Test-Path $bnd)) {
            Add-Type -AssemblyName System.IO.Compression.FileSystem
            $z = [System.IO.Compression.ZipFile]::OpenRead((Join-Path $game "base.kpf"))
            try { $e = $z.Entries | Where-Object { $_.FullName -eq "defaults/shock.bnd" }; $r = New-Object IO.StreamReader($e.Open()); Set-Content -Path $bnd -Value $r.ReadToEnd() -Encoding ASCII; $r.Close() } finally { $z.Dispose() }
        }
        $b = @(Get-Content $bnd)
        if (-not ($b -match 'dummy_cmd headlamp')) {
            $key = $null
            foreach ($k in "t", "h", "y", "n", "g", "j") { if (-not ($b -match "^\s*bind\s+$k\s")) { $key = $k; break } }
            if ($key) { $b += "bind $key ""set dummy_cmd headlamp"""; Set-Content -Path $bnd -Value ($b -join "`r`n") -Encoding ASCII
                        Say "Head lamp key: $($key.ToUpper())." "Tecla da lanterna: $($key.ToUpper())." }
            else { Say "No free key for the head lamp: add  bind <key> ""set dummy_cmd headlamp""  to user.bnd." "Sem tecla livre para a lanterna: ponha  bind <tecla> ""set dummy_cmd headlamp""  no user.bnd." }
        }
    }
    Write-Host ""; Write-Host "$ModName installed. / $ModName instalado." -ForegroundColor Green
    Write-Host "Start a NEW game: a save only runs the mods it was started with." -ForegroundColor Yellow
    Write-Host "  Comece um jogo NOVO: um save so roda os mods com que foi iniciado." -ForegroundColor Yellow
}
else {
    $otherOn = $Other -and (Test-Path (Join-Path $game "mods\$Other.kpf"))
    Get-ChildItem $files -Recurse -File | ForEach-Object {
        $rel = $_.FullName.Substring($files.Length + 1); $dst = Join-Path $game $rel
        if ($otherOn -and ($Shared -contains $rel)) { return }       # the other mod still needs it
        if (Test-Path $dst) { Remove-Item $dst -Force }
    }
    $dll = Join-Path $game "d3d11.dll"
    if (-not (Test-Path $dll) -and (Test-Path "$dll.bak")) { Move-Item "$dll.bak" $dll; Say "Your old d3d11.dll is back." "Seu d3d11.dll antigo voltou." }
    foreach ($f in $camMod, (Join-Path $cfgDir "cam_user.cfg")) {
        if (Test-Path $f) { $t = (Get-Content $f -Raw) -replace ([regex]::Escape("+$entry")), ""; Set-Content -Path $f -Value $t.TrimEnd() -Encoding ASCII }
    }
    Write-Host ""; Write-Host "$ModName removed. / $ModName removido." -ForegroundColor Green
}
Write-Host ""; Read-Host "Press Enter / Aperte Enter"
