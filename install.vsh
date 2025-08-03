println('vmeow\'s installation will modify your ${@VEXEROOT}, if this is not the path to V\'s source code the vmeow will fail to install.')
println('Additionally, this means you may need to uninstall vmeow to update V. See uninstall.vsh for that.')

if input('Continue? (y/N) ') != 'y' {
	println('Will not continue.')
	exit(0)
}

println('Adding vmeow to .../cmd/tools/vmeow.v')
cp('vmeow.v', @VEXEROOT + '/cmd/tools/vmeow.v')!

// add the vmeow tool
println('Adding vmeow to .../cmd/v/v.v')
vv := @VEXEROOT + '/cmd/v/v.v'
cp(vv, vv + '.bak')!
mut text := read_lines(vv)!
for i := 0; i < text.len; i++ {
	if text[i] == 'const external_tools = [' {
		text.insert(i + 1, "\t'meow',")
		break
	}
}
write_lines(vv, text)!

// notify about recompile
println('vmeow is almost installed, you will need to recompile V now.')
