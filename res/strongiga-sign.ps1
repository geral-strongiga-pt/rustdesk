# Strongiga: assina .exe/.dll/.msi com o certificado proprio StronGiga (segredos WINDOWS_SIGN_CERT
# e WINDOWS_SIGN_PASSWORD). Sem os segredos nao faz nada. So assina ficheiros ainda sem assinatura
# (os de terceiros, ja assinados, ficam como estao).
param([Parameter(Mandatory)][string]$Path)
$ErrorActionPreference = 'Stop'
if (-not $env:SG_CERT_B64) { Write-Host 'Sem certificado StronGiga: nada assinado.'; exit 0 }

$pfx = Join-Path $env:RUNNER_TEMP 'sg-codesign.pfx'
[IO.File]::WriteAllBytes($pfx, [Convert]::FromBase64String($env:SG_CERT_B64))
try {
  $signtool = Get-ChildItem "${env:ProgramFiles(x86)}\Windows Kits\10\bin\*\x64\signtool.exe" |
    Sort-Object FullName | Select-Object -Last 1
  if (-not $signtool) { throw 'signtool.exe nao encontrado' }

  $files = Get-ChildItem -LiteralPath $Path -Recurse -File |
    Where-Object { $_.Extension -in '.exe', '.dll', '.msi' } |
    Where-Object { (Get-AuthenticodeSignature -LiteralPath $_.FullName).Status -eq 'NotSigned' }

  foreach ($f in $files) {
    $ok = $false
    foreach ($ts in 'http://timestamp.digicert.com', 'http://timestamp.sectigo.com', 'http://timestamp.digicert.com') {
      & $signtool.FullName sign /fd sha256 /f $pfx /p $env:SG_CERT_PASS /d StrongDesk /tr $ts /td sha256 $f.FullName
      if ($LASTEXITCODE -eq 0) { $ok = $true; break }
      Start-Sleep 5
    }
    if (-not $ok) { throw "Falhou a assinatura de $($f.FullName)" }
  }
  Write-Host "Assinados com o certificado StronGiga: $(@($files).Count) ficheiro(s)"
} finally {
  Remove-Item $pfx -Force -ErrorAction SilentlyContinue
}
