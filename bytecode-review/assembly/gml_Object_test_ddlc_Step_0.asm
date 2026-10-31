.localvar 0 arguments

:[0]
push.s "DDLC/monika.txt"@336
conv.s.v
call.i file_exists(argc=1)
conv.v.b
bf [2]

:[1]
push.s "DDLC/monika.txt"@336
conv.s.v
call.i file_text_open_read(argc=1)
pop.v.v self.monikatx
push.v self.monikatx
call.i file_text_read_real(argc=1)
pop.v.v self.monika
push.v self.monikatx
call.i file_text_close(argc=1)
popz.v

:[2]
push.s "Programs/GMS.txt"@341
conv.s.v
call.i file_exists(argc=1)
conv.v.b
bf [4]

:[3]
push.s "Programs/GMS.txt"@341
conv.s.v
call.i file_text_open_read(argc=1)
pop.v.v self.GMStx
push.v self.GMStx
call.i file_text_read_real(argc=1)
pop.v.v self.GMS
push.v self.GMStx
call.i file_text_close(argc=1)
popz.v

:[4]
push.s "Programs/unity.txt"@343
conv.s.v
call.i file_exists(argc=1)
conv.v.b
bf [end]

:[5]
push.s "Programs/unity.txt"@343
conv.s.v
call.i file_text_open_read(argc=1)
pop.v.v self.Unitytx
push.v self.Unitytx
call.i file_text_read_real(argc=1)
pop.v.v self.Unity
push.v self.Unitytx
call.i file_text_close(argc=1)
popz.v

:[end]