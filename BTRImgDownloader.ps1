Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "BTRImgDownloader"
$form.Size = New-Object System.Drawing.Size(515, 700)
$form.StartPosition = "CenterScreen"

$lblStatus = New-Object System.Windows.Forms.Label
$lblStatus.Location = New-Object System.Drawing.Point(20, 15)
$lblStatus.Size = New-Object System.Drawing.Size(440, 30)
$form.Controls.Add($lblStatus)

$btnInstall = New-Object System.Windows.Forms.Button
$btnInstall.Location = New-Object System.Drawing.Point(20, 50)
$btnInstall.Size = New-Object System.Drawing.Size(440, 35)
$btnInstall.Text = "Install Python && gallery-dl"
$form.Controls.Add($btnInstall)

# --- Path Options --- #
$lblPath = New-Object System.Windows.Forms.Label
$lblPath.Location = New-Object System.Drawing.Point(20, 98)
$lblPath.Size = New-Object System.Drawing.Size(440, 20)
$lblPath.Text = "Save Location:"
$form.Controls.Add($lblPath)

$txtPath = New-Object System.Windows.Forms.TextBox
$txtPath.Location = New-Object System.Drawing.Point(20, 120)
$txtPath.Size = New-Object System.Drawing.Size(350, 25)
$txtPath.Text = "$env:USERPROFILE\Downloads"
$form.Controls.Add($txtPath)

$btnBrowse = New-Object System.Windows.Forms.Button
$btnBrowse.Location = New-Object System.Drawing.Point(380, 118)
$btnBrowse.Size = New-Object System.Drawing.Size(80, 25)
$btnBrowse.Text = "Browse..."
$btnBrowse.Add_Click({
    $dialog = New-Object System.Windows.Forms.FolderBrowserDialog
    if (Test-Path $txtPath.Text) { $dialog.SelectedPath = $txtPath.Text }
    if ($dialog.ShowDialog() -eq "OK") {
        $txtPath.Text = $dialog.SelectedPath
    }
})
$form.Controls.Add($btnBrowse)
# ------------------------------------

# Refresh the PATH env without restarting the PC
function Refresh-EnvPath {
    $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
}

# Dependency checker
function Check-Deps {
    Refresh-EnvPath
    $hasPy = [bool](Get-Command python -ErrorAction SilentlyContinue)
    $hasGdl = [bool](Get-Command gallery-dl -ErrorAction SilentlyContinue)

    if ($hasPy -and $hasGdl) {
        $lblStatus.Text = "Status: You can start now."
        $btnInstall.Enabled = $false
        $script:charButtons | ForEach-Object { $_.Enabled = $true }
    } else {
        $lblStatus.Text = "Status: Python / gallery-dl is not installed."
        $btnInstall.Enabled = $true
        $script:charButtons | ForEach-Object { $_.Enabled = $false }
    }
}

$btnInstall.Add_Click({
    $lblStatus.Text = "Installing..."
    $form.Refresh()
    winget install -e --id Python.Python.3.12 --silent --accept-package-agreements --accept-source-agreements
    Refresh-EnvPath
    pip install -U gallery-dl
    Check-Deps
})

# Action Buttons
$targets = [ordered]@{
    "Hitori Gotoh"  = "https://pinterest.com/search/pins/?q=hitori%20gotoh&rs=typed"
    "Ikuyo Kita"    = "https://pinterest.com/search/pins/?q=ikuyo%20kita&rs=typed"
    "Nijika Ijichi" = "https://pinterest.com/search/pins/?q=nijika%20ijichi&rs=typed"
    "Ryo Yamada"    = "https://pinterest.com/search/pins/?q=ryo%20yamada&rs=typed"
	"Kikuri Hiroi"  = "https://pinterest.com/search/pins/?q=kikuri%20hiroi&rs=typed"
	"Seika Ijichi"  = "https://pinterest.com/search/pins/?q=seika%20ijichi&rs=typed"
}

$y = 165
$script:charButtons = @()

foreach ($name in $targets.Keys) {
    $btn = New-Object System.Windows.Forms.Button
    $btn.Location = New-Object System.Drawing.Point(20, $y)
    $btn.Size = New-Object System.Drawing.Size(440, 35)
    $btn.Text = $name
    $url = $targets[$name]
    $folder = $name
    
	$btn.Add_Click({
        $dest = Join-Path $txtPath.Text $folder
        $cmd = "gallery-dl -d `"$dest`" `"$url`""
        $bytes = [System.Text.Encoding]::Unicode.GetBytes($cmd)
        $encoded = [Convert]::ToBase64String($bytes)
        Start-Process powershell -ArgumentList "-NoExit", "-EncodedCommand", $encoded
    }.GetNewClosure())

    $form.Controls.Add($btn)
    $script:charButtons += $btn
    $y += 45
}

# Credits
$lblCredit = New-Object System.Windows.Forms.Label
$lblCredit.Location = New-Object System.Drawing.Point(20, 445)
$lblCredit.Size = New-Object System.Drawing.Size(440, 20)
$lblCredit.Text = "made by raffa3527 - (Press Ctrl+C to cancel the download process)"
$lblCredit.ForeColor = [System.Drawing.Color]::Gray
$form.Controls.Add($lblCredit)

$lnkWeb = New-Object System.Windows.Forms.LinkLabel
$lnkWeb.Location = New-Object System.Drawing.Point(20, 470)
$lnkWeb.Size = New-Object System.Drawing.Size(440, 20)
$lnkWeb.Text = "My Website"
$lnkWeb.Add_LinkClicked({ Start-Process "https://ashyraffa32.github.io" })
$form.Controls.Add($lnkWeb)

$lnkTool = New-Object System.Windows.Forms.LinkLabel
$lnkTool.Location = New-Object System.Drawing.Point(20, 500)
$lnkTool.Size = New-Object System.Drawing.Size(440, 20)
$lnkTool.Text = "About This Tool"
$lnkTool.Add_LinkClicked({ Start-Process "https://github.com/Ashyraffa32/BTRImgDownloader" })
$form.Controls.Add($lnkTool)

$lblDisclaimer = New-Object System.Windows.Forms.Label
$lblDisclaimer.Location = New-Object System.Drawing.Point(20, 535)
$lblDisclaimer.Size = New-Object System.Drawing.Size(440, 65)
$lblDisclaimer.Text = "Disclaimer: Unofficial fan-made tool for personal use only. Bocchi the Rock! belongs to Aki Hamazi / Houbunsha / Aniplex. This tool only automates public Pinterest links and does not host any copyrighted images."
$lblDisclaimer.ForeColor = [System.Drawing.Color]::DimGray
$form.Controls.Add($lblDisclaimer)

Check-Deps
$form.ShowDialog()