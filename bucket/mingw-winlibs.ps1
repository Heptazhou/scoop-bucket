# pre_install
& ( Get-Process -Id $PID ).ProcessName -nop -c { $args[0] | Set-Location
	Copy-Item mingw32-make.exe make.exe
	Move-Item curl-ca-bundle.crt curl-ca-bundle.crt.txt -Force
} -args (Get-Item -ErrorAction Stop -LiteralPath $dir/bin)
