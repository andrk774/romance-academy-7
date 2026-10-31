.localvar 0 arguments

:[0]
pushbltn.v self.working_directory
push.s "check ddlc.bat"@335
add.s.v
push.s "open"@276
conv.s.v
call.i shell_do(argc=2)
popz.v

:[end]