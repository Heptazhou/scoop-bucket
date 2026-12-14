# post_install
& ( Get-Process -Id $PID ).ProcessName -nop -c { $args[0] | Set-Location
	$as = if ($args[1] -like '8.0.*') { '/q' } else { '/q', '/norestart' }
	$ec = @{ #~ https://docs.microsoft.com/windows/win32/msi/error-codes
		0    = 'ERROR_SUCCESS'
		1633 = 'ERROR_INSTALL_PLATFORM_UNSUPPORTED'
		1638 = 'ERROR_PRODUCT_VERSION'
		3010 = 'ERROR_SUCCESS_REBOOT_REQUIRED'
	}; Write-Host $as
	Get-ChildItem vcredist_*.exe | ForEach-Object Name | ForEach-Object {
		$p = Start-Process -PassThru $_ -ArgumentList $as -Wait
		$s = '[Process exited with code {0}] {1}' -f ($rv = $p.ExitCode), $_
		if ($ec.Contains($rv)) { Write-Host $s } else { Write-Warning $s }
	}
} -args (Get-Item -ErrorAction Stop -LiteralPath $original_dir), $version
