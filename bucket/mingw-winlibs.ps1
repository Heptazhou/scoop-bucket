# pre_install
& ( Get-Process -Id $PID ).ProcessName -nop -c { Set-Location $args[0]
	Copy-Item mingw32-make.exe make.exe
	Move-Item curl-ca-bundle.crt curl-ca-bundle.crt.txt -Force
} -args (Get-Item -ErrorAction Stop -LiteralPath $dir/bin)
