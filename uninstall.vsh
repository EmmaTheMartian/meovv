println('vmeow\'s uninstallation will modify your ${@VEXEROOT}, if this is not the path to V\'s source code the vmeow will fail to uninstall.')

if input('Continue? (y/N) ') != 'y' {
	println('Will not continue.')
	exit(0)
}

println('Removing .../cmd/tools/vmeow.v')
rm(@VEXEROOT + '/cmd/tools/vmeow.v')!

// remove the vmeow tool
println('Removing vmeow from .../cmd/v/v.v')
vv := @VEXEROOT + '/cmd/v/v.v'
write_file(vv, read_file(vv)!.replace_once("\t'meow',\n", ''))!

// notify about recompile
println('vmeow is almost uninstalled, you will need to recompile V now.')
