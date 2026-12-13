# pre_install
& ( Get-Process -Id $PID ).ProcessName -nop -c { $args[0] | Set-Location
	Set-Content -Encoding ascii ffmpeg.cmd '@ffmpeg.exe -hide_banner -hwaccel auto %*'
	Set-Content -Encoding ascii ffplay.cmd '@ffplay.exe -hide_banner -hwaccel auto %*'
	Set-Content -Encoding ascii ffprobe.cmd '@ffprobe.exe -hide_banner -hwaccel auto %*'
} -args (Get-Item -ErrorAction Stop -LiteralPath $dir/bin)
