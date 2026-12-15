# post_install
& ( Get-Process -Id $PID ).ProcessName -nop -c { $args[0] | Set-Location
	pnpm config set enable-global-virtual-store true
	pnpm config set shell-emulator true
	pnpm config set update-notifier false
	# https://github.com/pnpm/pnpm/blob/release/10/packages/plugin-commands-setup/src/setup.ts
	$exe = '.tools/pnpm-exe'; $dir = $args[0] -replace '\\', '/'
	pnpm config set cache-dir $dir/cache
	pnpm config set state-dir $dir/state
	pnpm config set store-dir $dir/store
	pnpm setup; if (Test-Path $exe) { Remove-Item -Recurse $exe }
} -args (Get-Item -ErrorAction Stop -LiteralPath $persist_dir)
