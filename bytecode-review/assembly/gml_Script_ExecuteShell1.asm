.localvar 0 arguments
.localvar 1 ExecuteShell_result 102

:[0]
pushbltn.v self.os_type
pushi.e 0
cmp.i.v EQ
bf [5]

:[1]
pushbltn.v self.argument_count
pushi.e 2
cmp.i.v LTE
bf [3]

:[2]
pushi.e -1
pushi.e 1
push.v [array]self.argument
pushi.e -1
pushi.e 0
push.v [array]self.argument
pushi.e 0
conv.i.v
pushi.e 1
conv.i.v
pushi.e 2
conv.i.v
pushi.e 0
conv.i.v
pushi.e 0
conv.i.v
push.s "ExecuteShell"@284
conv.s.v
push.s "ExecuteShell.dll"@285
conv.s.v
call.i external_define(argc=7)
call.i external_call(argc=3)
pop.v.v local.ExecuteShell_result
b [4]

:[3]
pushi.e -1
pushi.e 2
push.v [array]self.argument
pushi.e -1
pushi.e 1
push.v [array]self.argument
pushi.e -1
pushi.e 0
push.v [array]self.argument
pushi.e 0
conv.i.v
pushi.e 0
conv.i.v
pushi.e 1
conv.i.v
pushi.e 3
conv.i.v
pushi.e 0
conv.i.v
pushi.e 0
conv.i.v
push.s "ExecuteShellEx"@289
conv.s.v
push.s "ExecuteShell.dll"@285
conv.s.v
call.i external_define(argc=8)
call.i external_call(argc=4)
pop.v.v local.ExecuteShell_result

:[4]
push.s "ExecuteShell.dll"@285
conv.s.v
call.i external_free(argc=1)
popz.v
pushbltn.v self.keyboard_lastkey
call.i keyboard_clear(argc=1)
popz.v
pushbltn.v self.mouse_lastbutton
call.i mouse_clear(argc=1)
popz.v
pushloc.v local.ExecuteShell_result
ret.v

:[5]
pushbltn.v self.os_type
pushi.e 1
cmp.i.v EQ
bf [7]

:[6]
pushi.e -1
pushi.e 1
push.v [array]self.argument
pushi.e -1
pushi.e 0
push.v [array]self.argument
pushi.e 0
conv.i.v
pushi.e 1
conv.i.v
pushi.e 2
conv.i.v
pushi.e 0
conv.i.v
pushi.e 0
conv.i.v
push.s "ExecuteShell"@284
conv.s.v
push.s "ExecuteShell.dylib"@295
conv.s.v
call.i external_define(argc=7)
call.i external_call(argc=3)
pop.v.v local.ExecuteShell_result
push.s "ExecuteShell.dylib"@295
conv.s.v
call.i external_free(argc=1)
popz.v
pushbltn.v self.keyboard_lastkey
call.i keyboard_clear(argc=1)
popz.v
pushbltn.v self.mouse_lastbutton
call.i mouse_clear(argc=1)
popz.v
pushloc.v local.ExecuteShell_result
ret.v

:[7]
pushbltn.v self.os_type
pushi.e 6
cmp.i.v EQ
bf [end]

:[8]
pushi.e -1
pushi.e 1
push.v [array]self.argument
pushi.e -1
pushi.e 0
push.v [array]self.argument
pushi.e 0
conv.i.v
pushi.e 1
conv.i.v
pushi.e 2
conv.i.v
pushi.e 0
conv.i.v
pushi.e 0
conv.i.v
push.s "ExecuteShell"@284
conv.s.v
push.s "ExecuteShell.so"@296
conv.s.v
call.i external_define(argc=7)
call.i external_call(argc=3)
pop.v.v local.ExecuteShell_result
push.s "ExecuteShell.so"@296
conv.s.v
call.i external_free(argc=1)
popz.v
pushbltn.v self.keyboard_lastkey
call.i keyboard_clear(argc=1)
popz.v
pushbltn.v self.mouse_lastbutton
call.i mouse_clear(argc=1)
popz.v
pushloc.v local.ExecuteShell_result
ret.v

:[end]