# post_install
& ( Get-Process -Id $PID ).ProcessName -nop -c { $args[0] | Set-Location
	$ec = @{ #~ https://docs.microsoft.com/windows/win32/msi/error-codes
		0    = 'ERROR_SUCCESS'
		1633 = 'ERROR_INSTALL_PLATFORM_UNSUPPORTED'
		1638 = 'ERROR_PRODUCT_VERSION'
		3010 = 'ERROR_SUCCESS_REBOOT_REQUIRED'
	}; Write-Host
	Get-ChildItem vcredist_*.exe | ForEach-Object Name | ForEach-Object {
		$a = if ($_ -match '_2005_') { '/q' } else { '/q', '/norestart' }
		$p = Start-Process -PassThru $_ -ArgumentList $a -Wait
		$s = '[Process exited with code {0}] {1}' -f ($x = $p.ExitCode), $_
		if ($ec.Contains($x)) { Write-Host $s } else { Write-Warning $s }
	}
} -args (Get-Item -ErrorAction Stop -LiteralPath $original_dir)
