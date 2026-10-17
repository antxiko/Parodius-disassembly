# Un clip por fase (2 a 9): intocable, disparando, cuadro a cuadro de 26 a 40 s
Set-Location (Split-Path -Parent $PSScriptRoot)

foreach ($f in 2..9) {
  & .\tools\lanza_vram.ps1 -dir "clip$f" -tiempos "40" -teclas "10:8:0x01 15:8:0x01" -bp "0x4FFB:0xE241:$f" -fijo "0xE229:1" -fijo_desde 16 -dispara 18 -escrituras 1 -cuadros "26 40"
}
"listo" | Out-File -Encoding ascii work/clips-listo.txt
