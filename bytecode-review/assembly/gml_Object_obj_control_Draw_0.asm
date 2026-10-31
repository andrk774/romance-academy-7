.localvar 0 arguments

:[0]
push.s "'Enter' to Switch, 'Esc' to Exit"@611
conv.s.v
call.i string_hash_to_newline(argc=1)
push.v self.y
push.v self.x
call.i draw_text(argc=3)
popz.v

:[end]