.localvar 0 arguments

:[0]
pushbltn.v self.working_directory
push.s "love u.txt"@275
add.s.v
push.s "open"@276
conv.s.v
call.i shell_do(argc=2)
popz.v
call.i game_end(argc=0)
popz.v

:[end]