.localvar 0 arguments

:[0]
pushglb.v global.idioma
push.s "ES"@4
cmp.s.v EQ
bf [2]

:[1]
push.s "Cuando los pétalos de los cerezos de la academia del romance florecen..."@429
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "Todo puede pasar."@430
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
b [7]

:[2]
pushglb.v global.idioma
push.s "EN"@8
cmp.s.v EQ
bf [4]

:[3]
push.s "when the cherry petals of the romance magic academy bloom..."@431
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "Anthyding can hadplen."@432
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
b [7]

:[4]
pushglb.v global.idioma
push.s "RU"@11
cmp.s.v EQ
bf [6]

:[5]
push.s "Когда цветут вишневые лепестки Академии Романтики..."@433
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "Все, что может случиться."@434
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
b [7]

:[6]
push.s "Quando as pétalas da Academia de Romance florescem..."@435
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "Tudo pode acontecer."@436
pushi.e -1
pushi.e 1
pop.v.s [array]self.text

:[7]
pushi.e 0
pop.v.i self.num

:[end]