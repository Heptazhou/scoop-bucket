# post_install
& ( Get-Process -Id $PID ).ProcessName -nop -c {
	Set-Location -LiteralPath $args[0]
	(Test-Path ($f = 'XXMI Launcher Config.json')) -or
	(Copy-Item Backups/$f -ErrorAction Ignore)
} -args $dir
