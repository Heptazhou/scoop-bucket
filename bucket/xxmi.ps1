# pre_install
& ( Get-Process -Id $PID ).ProcessName -nop -c { Set-Location $args[0]
	(Test-Path ($f = 'XXMI Launcher Config.json')) -or
	(Test-Path Backups/$f) -and (Copy-Item Backups/$f)
} -args (Get-Item -ErrorAction Stop -LiteralPath $dir)
