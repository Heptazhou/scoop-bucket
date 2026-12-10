# post_install
& ( Get-Process -Id $PID ).ProcessName -nop -c {
	Set-Location -LiteralPath $args[0]; Set-Location bin
	Copy-Item mingw32-make.exe make.exe
	Move-Item curl-ca-bundle.crt curl-ca-bundle.crt.txt -Force -ErrorAction Ignore
} -args $dir
