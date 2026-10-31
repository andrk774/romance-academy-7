.localvar 0 arguments

:[0]
push.s "TXT_"@445
push.v self.scr
add.v.s
pop.v.v self.script
push.v self.script
call.i asset_get_index(argc=1)
call.i script_execute(argc=1)
popz.v
push.v self.scr
pop.v.v self.AF
push.v self.scr
pop.v.v global.quest

:[end]