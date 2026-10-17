# Una partida por personaje: intocable, disparando, y cada casilla encendida a mano
# (0xE24D = n) y pedida con la M (fila 4, 0x04): 2 misil, 3 doble, 4 laser, 5 opcion x2, 7 barrera, 6 "?"
Set-Location (Split-Path -Parent $PSScriptRoot)
$casillas = @(@(20,2),@(26,3),@(32,4),@(38,5),@(41,5),@(46,7),@(52,6))
foreach ($k in 0..4) {
  $t = "10:8:0x01"; for ($i=0; $i -lt $k; $i++) { $t += " " + (12 + 0.5*$i) + ":8:0x40" }; $t += " 15:8:0x01"
  $p = ""
  foreach ($c in $casillas) { $p += " $($c[0]):0xE24D:$($c[1])"; $t += " $($c[0] + 0.05):4:0x04" }
  & .\tools\lanza_vram.ps1 -dir "armas$k" -tiempos "20 60" -teclas $t -pokes $p.Trim() -fijo "0xE229:1" -fijo_desde 16 -dispara 17 -escrituras 1 -cuadros "18 60"
}
"listo" | Out-File -Encoding ascii work/armas-listo.txt
