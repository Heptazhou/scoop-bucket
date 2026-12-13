# post_install
& ( Get-Process -Id $PID ).ProcessName -nop -c { $args[0] | Set-Location
	!(Test-Path ($f = 'XXMI Launcher Config.json')) -and
	((Test-Path Backups/$f) -and (Copy-Item Backups/$f))
	# https://github.com/SpectrumQT/XXMI-Launcher/tree/master/Themes/Default
	if (Test-Path Themes.original/Default -PathType Container) {
		Copy-Item Themes.original/Default -Recurse -Force Themes
		if ($?) { Remove-Item -Recurse Themes.original }
	}
} -args (Get-Item -ErrorAction Stop -LiteralPath $dir)
