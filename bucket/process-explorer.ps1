# pre_install
Get-ChildItem -LiteralPath $dir *.exe -Exclude procexp.exe | Remove-Item

# # pre_install (64bit)
# Copy-Item $dir/procexp.exe -LiteralPath $dir/procexp64.exe
# Get-ChildItem -LiteralPath $dir *.exe -Exclude procexp.exe | Remove-Item
#
# # pre_install (arm64)
# Copy-Item $dir/procexp.exe -LiteralPath $dir/procexp64a.exe
# Get-ChildItem -LiteralPath $dir *.exe -Exclude procexp.exe | Remove-Item
