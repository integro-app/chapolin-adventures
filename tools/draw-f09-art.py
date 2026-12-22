#!/usr/bin/env python3
"""F09 – Goteiras: original 1:1 RGBA pixel art drawn to native tile contacts."""
from importlib.machinery import SourceFileLoader
from importlib.util import spec_from_loader, module_from_spec
from pathlib import Path
from math import cos,sin,hypot,pi
from random import Random
import json
import hashlib
from PIL import Image, ImageDraw
ROOT=Path(__file__).resolve().parents[1]
spec=spec_from_loader('harvest_f08',SourceFileLoader('harvest_f08',str(ROOT/'tools/draw-f08-art.py')))
base=module_from_spec(spec);spec.loader.exec_module(base)
canvas,rect,poly,line,dot,ellipse,rgb,mix,shade,weather,qweather,arche,window,cornice,roof_plane=(getattr(base,k) for k in ("canvas","rect","poly","line","dot","ellipse","rgb","mix","shade","weather","qweather","arche","window","cornice","roof_plane"))
base.rng.seed(9704)
rng=Random(974)
TARGET=ROOT/'assets/art/f09'
FAR,MID,NEAR='backgrounds/far','backgrounds/mid','backgrounds/near'
records=[]

def art(w,h):
    im=canvas(w,h);return im,ImageDraw.Draw(im)

def output(img,family,name,placement,contact='decorative_only',pivot=None):
    p=TARGET/family/(name+'.png');p.parent.mkdir(parents=True,exist_ok=True);img.save(p,optimize=True)
    layer,ratio={FAR:('far',.12),MID:('mid',.26),NEAR:('architecture/world_locked',1.),'tiles':('gameplay',1.),'props':('gameplay',1.),'fx':('effects',1.)}[family]
    pbytes=p.read_bytes()
    records.append(dict(id='f09_'+name,version='1',family=family,stage_or_global='f09_goteiras',png_path=str(p.relative_to(ROOT)),png_size=list(img.size),logical_size=list(img.size),
        pivot=pivot if pivot is not None else [img.width//2,img.height], alpha='opaque' if img.getchannel('A').getextrema()==(255,255) else 'straight RGBA8',
        layer=layer,parallax=ratio,placement=placement,collision_or_decorative_only=contact,states=['static'],frames=1,fps=0,
        source_license='Original do projeto, desenhado especificamente para a F09',source_master_path='tools/draw-f09-art.py',approval={'status':'technical_qa','director':None},
        standard_revision='1.1',reference='CA-ART-MASTER-001 / F08 identidade urbana',palette_family='tempestade: ardósia, bronze, terracota, amarelo doméstico',light_direction='upper_left',
        evidence={'file_qa':'RGBA8 1:1 / SHA-256 '+hashlib.sha256(pbytes).hexdigest(),'game_screenshot':None,'android_playtest':None,'visual_review':None},
        exception='Painel arquitetônico decorativo; colisão corre apenas em superfícies dedicadas.' if family==NEAR else None))

def cloud(x,y):
    return (.39*sin(x*.041+y*.064)+.28*cos(x*.071-y*.095)
            +.14*sin(x*.158+y*.15)+.09*cos(x*.270-y*.32)+.06*sin(x*.4+y*.41))

def sky():
    im,d=art(1536,384)
    for y in range(384):
        for x in range(1536):
            t=max(0,min(1,y/330)); warmth=max(0,(x-540)/1000)
            c=mix('171c31',mix('575569','896765',warmth),floorband(t*t)*.94)
            thickness=max(0,1-abs(y-120-39*sin(x*.0038))/126)
            k=(cloud(x,y)+.675)*thickness
            if k>.26:
                grey=mix('53627a','746679',warmth*.65)
                c=mix(c,grey,min(.79,(k-.26)*1.14))
                rim=cloud(x-5,y-2)-cloud(x,y)
                if rim<-.05:c=mix(c,'a18b94',min(.25,-rim*.76)*max(0,(k-.3)*2))
                if rim>.065:c=mix(c,'2b3045',min(.20,rim*.84))
            faint=sin(x*.03+y*.03)+cos(x*.021-y*.045)
            c=shade(c,1 if faint>1.5 else -1 if faint<-1.6 else 0)
            dot(d,(x,y),c)
    for _ in range(32):
        x=rng.randrange(100,1480);y=rng.randrange(145,340)
        if rng.random()<.72: continue
        cc=im.getpixel((x,y))[:3]
        line(d,[(x,y),(x-4,y+7)],mix(cc,'8e8d98',.13))
    output(im,FAR,'sky','Céu de chuva contínuo; sem lua, sem repetição; 0.12 no deslocamento x.',pivot=[0,0])

def floorband(t): return int(t*29)/29

def skyline():
    im,d=art(2368,280)
    for i,(y,f,ink) in enumerate([(134,29,'4c485e'),(158,41,'424357'),(187,22,'3b3b4c')]):
        ridge=[(x,y+int(f*(.59*sin(x*.0064+(i+2)*1.9)+.23*sin(x*.0164+i*.4)))) for x in range(0,2369,4)]
        poly(d,ridge+[(2368,279),(0,279)],ink)
        line(d,[(x,yy+2) for x,yy in ridge],shade(ink,-6))
    for i,(y,c,c2) in enumerate([(189,'39384b','5c4853'),(201,'323345','544453'),(214,'272b3d','483b4d')]):
        x=-20
        while x<2368:
            w=rng.randrange(25,83); yy=y+rng.randrange(-25,20)
            if rng.random()<.21:yy-=26
            col=shade(mix(c,c2,(x/2368)**2),rng.randrange(-6,6))
            rect(d,(x,yy,x+w,275),col)
            if rng.random()<.72:
                ridge=x+rng.randint(7,w-6)
                poly(d,[(x-1,yy),(ridge,yy-rng.randint(6,16)),(x+w+2,yy)],shade(col,-16))
                line(d,[(x-1,yy),(ridge,yy-5)],shade(col,7))
            else: rect(d,(x-2,yy-3,x+w+2,yy),shade(col,-16))
            if rng.random()<.61:
                px=x+rng.randrange(5,w-5)
                rect(d,(px,yy-11,px+4,yy+2),shade(col,-8))
                if rng.random()<.37:
                    line(d,[(px,yy-28),(px,yy-7)],shade(col,-10))
                    for j in [yy-23,yy-27]:line(d,[(px-5,j),(px+5,j)],shade(col,-11))
            for wy in range(yy+7,273,13):
                for wx in range(x+6,x+w-5,10):
                    q=rng.random()
                    if q>.40:
                        rect(d,(wx,wy,wx+3,wy+4),shade(col,-12))
                        if q>.88:rect(d,(wx,wy+1,wx+2,wy+2),mix(col,'c89472',.42))
            x+=w+rng.randint(-8,5)
    for y in range(258,280):
        for x in range(2368):
            p=im.getpixel((x,y))
            col=mix('282a3d','483947',x/2368)
            dot(d,(x,y),mix(p[:3],col,(y-258)/22) if p[3] else col)
    output(im,MID,'skyline','Rua e bairro distantes contínuos; sem colisão e sem repetição.',pivot=[0,280])

def wetwall(d,box,b,c,lights=()):
    x0,y0,x1,y1=box
    weather(d,box,b,c,.31,lights)
    for _ in range(max(10,(x1-x0)//5)):
        x=rng.randint(x0+2,x1-2);y=rng.randint(y0+3,y1-10);height=rng.randint(2,min(54,y1-y))
        tone=shade(mix(b,c,.24),rng.randint(-17,-7))
        line(d,[(x,y),(x+(height//28),y+height)],tone,rng.choice([1,1,1,2]))
    for _ in range((x1-x0)//7):
        x=rng.randint(x0+3,x1-4);y=rng.randint(y0+11,y1-6)
        if rng.random()<.36:
            ww=rng.randint(3,min(14,x1-x-1));hh=rng.randint(2,min(8,y1-y))
            p=[(x,y),(x+ww//3,y-2),(x+ww,y+2),(x+ww-1,y+hh),(x+ww//4,y+hh+1)]
            poly(d,p,shade(b,-13));line(d,[p[-1],p[-2]],shade(c,5))

def timber(d,x,y,w,h,tone='78544c'):
    rect(d,(x,y,x+w-1,y+h-1),shade(tone,-20))
    rect(d,(x+1,y+1,x+w-3,y+h-3),tone)
    line(d,[(x+1,y+1),(x+w-3,y+1)],shade(tone,22))
    for _ in range(max(2,(w*h)//62)):
        gx=rng.randrange(x+2,max(x+3,x+w-4)); gy=rng.randrange(y+2,max(y+3,y+h-3))
        line(d,[(gx,gy),(min(x+w-4,gx+rng.randrange(1,11)),gy)],shade(tone,rng.randint(-15,13)))
    rect(d,(x,y+h-2,x+w-1,y+h-1),shade(tone,-18))

def bricked(d,box,pal,shadow):
    x0,y0,x1,y1=box
    rect(d,box,shadow)
    for j,y in enumerate(range(y0,y1,11)):
        for i,x in enumerate(range(x0-15+(j%2)*10,x1,22)):
            xx=max(x,x0); xr=min(x+21,x1)
            if xx>xr:continue
            hue=shade(pal,rng.randint(-9,10)+round(7*(1-(y-y0)/max(y1-y0,1))))
            rect(d,(xx,y,xr,min(y+9,y1)),hue)
            line(d,[(xx,y),(xr,y)],shade(hue,14))
            if xx==x:line(d,[(xx,y),(xx,min(y+9,y1))],shade(hue,9))
            line(d,[(xx,min(y+9,y1)),(xr,min(y+9,y1))],shade(hue,-15))
            for _ in range(5):
                dx=rng.randint(xx,xr);dy=rng.randint(y,min(y+8,y1));dot(d,(dx,dy),shade(hue,rng.randint(-15,15)))

def grate(d,x,y,w,h):
    rect(d,(x,y,x+w-1,y+h-1),'252332')
    rect(d,(x+1,y+1,x+w-2,y+h-2),'534a54')
    rect(d,(x+4,y+5,x+w-5,y+h-5),'232432')
    line(d,[(x+1,y+1),(x+w-2,y+1)],'867276')
    for yy in range(y+6,y+h-6,5):
        line(d,[(x+5,yy),(x+w-6,yy)],'696373',2)
        line(d,[(x+5,yy+1),(x+w-6,yy+1)],'403f51')

def crack(d,x,y,steps,dark='483947',light='b38673'):
    p=[(x,y)]
    for i in range(steps):
        x+=rng.randrange(-9,10); y+=rng.randrange(2,8);p.append((x,y))
    line(d,p,dark)
    line(d,[(px-1,py+1) for px,py in p[1:]],light)

def facade(roof=False):
    im,d=art(384,220)
    if roof:
        bays=[(0,111,37,'625969','817080'),(105,279,17,'575668','8c7378'),(276,383,47,'685663','947675')]
    else:
        bays=[(2,140,37,'755463','a67b77'),(142,265,47,'66545d','aa897a'),(268,381,63,'565c66','988078')]
    for i,(x,x1,y,b,c) in enumerate(bays):
        xc=(x+x1)//2
        wetwall(d,(x,y+19,x1,219),b,c,[(xc+12,y+86,68)])
        rect(d,(x+3,y+21,x+7,219),shade(b,16));rect(d,(x1-4,y+21,x1,219),shade(b,-25))
        roof_plane(d,x,x1,y,rgb('3c483f' if (i==2 and not roof) else '394555' if roof else '684750'))
        cornice(d,x+3,y+26,x1-4,b)
        for xx in [x+21,x1-45]:
            window(d,xx,y+44,26,34,rgb(b),on=(i+int(xx==x+21))%3!=1,shutter=(x1-x)>112,balcony=roof and i==1)
        if not roof or i!=1:
            arche(d,xc-20,137+i*7,40,82-i*7,rgb(b),lit=i==0)
        else:
            grate(d,xc-31,130,61,42)
            rect(d,(xc-37,178,xc+35,199),'4d4552')
            for x0 in range(xc-37,xc+36,8):line(d,[(x0,181),(x0,197)],'796875')
            rect(d,(xc-39,178,xc+37,180),'68535b')
        for xx in [x+12,x1-10]:
            crack(d,xx,y+81,4)
        rect(d,(x+4,205,x1-5,219),shade(b,-15))
        for xx in range(x+8,x1-5,13):
            line(d,[(xx,209),(xx,218)],shade(b,-26))
        rx=x1-8
        line(d,[(rx,y+22),(rx,200),(rx-9,214),(rx-16,214)],'3c3e52',5)
        line(d,[(rx-2,y+22),(rx-2,199),(rx-10,213),(rx-16,213)],'89808a')
        for dy in range(y+38,196,23):
            rect(d,(rx-3,dy,rx+4,dy+2),'554b5d');dot(d,(rx-3,dy),'a09291')
    output(im,NEAR,'roof_house' if roof else 'facade','Parede com vãos, calhas e base ancorada à rua; telha decorativa menos clara que o topo jogável.')

def interior(kind):
    im,d=art(384,220)
    kitchen=kind=='kitchen'; warm='9e7764' if kitchen else '8a6c6b'; cold='544553' if kitchen else '4f4655'
    wetwall(d,(0,3,383,219),cold,warm,[(108,82,89),(274,77,115)])
    rect(d,(0,0,383,8),'453b4a');rect(d,(0,9,383,11),'8e726d');rect(d,(0,12,383,14),'503e4b')
    rect(d,(0,15,383,21),shade(cold,-16));line(d,[(0,21),(383,21)],'836361')
    for x in [6,189,376]:
        timber(d,x,12,8,207,'685053');line(d,[(x,21),(x,207)],'a77b70')
    for x in [31,88,160,214,335]:
        crack(d,x,rng.randint(24,42),rng.randrange(4,9),'46394a','997269')
    if kitchen:
        # Glazed yellow wall tiles; work area does not claim any invisible collision.
        for row in range(6):
            for col in range(23):
                x=2+col*17; y=111+row*17
                t=mix('685968','a58e7d',.40+(.32 if col in range(4,11) else .05))
                t=shade(t,rng.randint(-7,7)-row*2)
                rect(d,(x,y,min(x+16,382),min(y+16,215)),shade(t,-19))
                rect(d,(x+1,y+1,min(x+15,382),min(y+15,214)),t)
                line(d,[(x+2,y+2),(min(x+14,382),y+2)],shade(t,14))
                if rng.random()<.11:
                    line(d,[(x+10,y+4),(x+7,y+8),(x+10,y+12)],shade(t,-22))
        for x,on in [(30,False),(218,True)]:
            window(d,x,42,64,57,rgb('6e5556'),on=on,shutter=True)
            for xx in [x+6,x+15,x+42,x+48]:line(d,[(xx,50),(xx-4,88)],'676073' if not on else 'ab7963')
        for x,w in [(21,104),(257,87)]:
            timber(d,x,125,w,8,'886657')
            for j in range(4):
                xx=x+8+j*(w//4);h=rng.randrange(7,18)
                rect(d,(xx,125-h,xx+9,124),rng.choice(['62565b','746463','8e7869','8d6d5c']))
                line(d,[(xx,125-h),(xx+8,125-h)],'b09582')
            for xx in [x+8,x+w-12]:
                poly(d,[(xx,133),(xx+12,133),(xx,147)],'514452')
        arche(d,135,93,38,126,rgb('69515a'),lit=True)
    else:
        for x in [36,221]:
            arche(d,x,71,69,148,rgb('63515a'),lit=x>100)
        for x in [125,328]:
            grate(d,x,90,41,47);line(d,[(x-8,142),(x+48,142)],'907972',2)
        for y in [152,159,188]:
            line(d,[(0,y),(383,y)],shade(cold,-5))
        # Exposed but painted service water pipe, clamped into existing jambs.
        line(d,[(10,174),(328,174),(347,185),(347,206)],'353949',7)
        line(d,[(10,171),(328,171),(349,183),(349,206)],'82818a',2)
        for x in range(18,324,39):
            rect(d,(x,168,x+5,178),'9d8582');dot(d,(x+1,171),'cfb3a0')
    rect(d,(0,211,383,219),'453742')
    line(d,[(0,211),(383,211)],'967464',2)
    output(im,NEAR,kind,'Interior montado na parede; painel deve tocar a superfície de piso; peças de interação são separadas.')

def cellar():
    im,d=art(512,224)
    bricked(d,(0,0,511,223),'524052','332a3c')
    for x in [9,161,338,493]:
        rect(d,(x,1,x+10,223),'4f404f');line(d,[(x,1),(x,223)],'77626b',2)
        for y in range(8,220,18):line(d,[(x+1,y),(x+8,y)],'79616b')
    arche(d,47,51,95,172,rgb('5c4855'))
    arche(d,377,86,75,137,rgb('5a4753'),metal=True)
    for x,y in [(203,96),(349,84)]:
        for yy in range(y-21,y+76):
            for xx in range(x-40,x+39):
                r=hypot((xx-x)*1.14,(yy-y)*.83)/60
                if r<1:
                    p=im.getpixel((xx,yy))
                    dot(d,(xx,yy),mix(p[:3],'ad7a61',(1-r)**2*.6))
    line(d,[(0,53),(213,53),(228,66),(228,144),(233,149),(511,149)],'2b2b3f',11)
    line(d,[(0,50),(212,50),(230,63),(230,142),(235,145),(511,145)],'777280',3)
    line(d,[(0,51),(212,51),(227,63),(227,145),(233,147),(511,147)],'66667a')
    for x,y in [(11,53),(86,53),(135,53),(197,53),(228,108),(253,149),(329,149),(386,149),(493,149)]:
        rect(d,(x-2,y-8,x+5,y+7),'493f54')
        rect(d,(x-1,y-7,x+3,y+5),'8b7f84');dot(d,(x,y+4),'b9a595')
    for x in [14,115,145,179,236,284,338,376,438,470]:
        y=rng.randint(140,196)
        for m in range(7):
            xx=x+rng.randrange(0,7);yy=y+rng.randrange(-3,7)
            line(d,[(xx,yy),(xx+1,yy+rng.randrange(2,11))],'524b55')
    line(d,[(0,219),(511,219)],'63505d',3)
    output(im,NEAR,'cellar','Parede de galeria com tubulação atrás do herói; base no piso inferior; alfa nativo.')

def tiles():
    for name,h in [('stone',60),('wood',60),('slate',18),('brick',60),('iron',18)]:
        im,d=art(64,h)
        if name=='brick':
            bricked(d,(0,0,63,h-1),'573f52','32293e');line(d,[(0,0),(63,0)],'a38478')
        elif name=='stone':
            for j,y in enumerate(range(0,h,12)):
                for i,x in enumerate(range(-16+j%2*8,64,16)):
                    x0,x1=max(0,x),min(63,x+15)
                    if x0>x1:continue
                    c=shade(mix('4f4a57','72676e',.55),rng.randint(-6,8)-j*3)
                    weather(d,(x0,y,x1,min(y+11,h-1)),c,shade(c,11),.46)
                    line(d,[(x0,min(y+11,h-1)),(x1,min(y+11,h-1))],shade(c,-14))
                    if x>=0:line(d,[(x0,y),(x0,min(y+10,h-1))],shade(c,-18))
            line(d,[(0,0),(63,0)],'b1a093');line(d,[(0,1),(63,1)],'89808b')
        elif name=='wood':
            for j,y in enumerate(range(0,h,10)):
                for i,x in enumerate(range(-16+j%2*8,64,24)):
                    x0=max(x,0); w=min(x+24,64)-x0
                    if w<3:continue
                    timber(d,x0,y,w,10,shade('725152',rng.randint(-10,11)-j*2))
            line(d,[(0,0),(63,0)],'c19372');line(d,[(0,1),(63,1)],'9c7465')
        elif name=='slate':
            for j,y in enumerate(range(0,h,6)):
                for i,x in enumerate(range(-16+j%2*8,64,16)):
                    x0,x1=max(0,x),min(63,x+15)
                    if x0>x1:continue
                    c=shade('475569',rng.randint(-9,9)+j*2)
                    rect(d,(x0,y,x1,y+4),c);line(d,[(x0,y+1),(x1,y+1)],shade(c,15))
                    line(d,[(x0,y+5),(x1,y+5)],shade(c,-20))
                    if x>=0:line(d,[(x0,y+2),(x0,y+4)],shade(c,-20))
                    for _ in range(3):
                        px=rng.randrange(x0,x1+1);dot(d,(px,y+2),shade(c,16))
            line(d,[(0,0),(63,0)],'a3a4a9')
            for x in [4,9,20,33,46,61]:dot(d,(x,1),'a7a9b1')
        else:
            rect(d,(0,0,63,17),'3e4054');rect(d,(0,1,63,3),'717586')
            rect(d,(0,0,63,0),'ada29b');rect(d,(0,4,63,5),'474b5e')
            for x in range(0,64,12):
                line(d,[(x,16),(x+9,6)],'2d2c40',4)
                line(d,[(x+1,16),(x+10,6)],'637484',2)
                dot(d,(x+3,2),'c0a897')
            rect(d,(0,16,63,17),'6e6979')
        output(im,'tiles',name,'Repetição modular nativa, último trecho recortado; topo no y=0.','top_y0 quando no retângulo físico',pivot=[0,0])

def cabinet():
    im,d=art(85,78)
    ellipse(d,(1,68,84,77),(24,21,35,130))
    for x in [10,66]:
        rect(d,(x,64,x+9,76),'473847');line(d,[(x+1,65),(x+1,75)],'75545c')
    timber(d,4,5,77,64,'75525a');timber(d,13,12,29,50,'8b6862');timber(d,44,12,28,50,'765760')
    for x in [18,48]:
        rect(d,(x,15,x+19,57),'604851')
        timber(d,x+2,17,17,39,'795a59')
    for x in [36,49]:
        ellipse(d,(x-1,36,x+3,41),'362f44');dot(d,(x,37),'d1b58f')
    rect(d,(0,0,84,5),'786164');line(d,[(0,0),(84,0)],'deb18b')
    line(d,[(2,2),(80,2)],'ab796f');line(d,[(2,5),(80,5)],'533e4d')
    output(im,'props','cabinet','Armário de madeira encostado no piso, tampo plano firme.','top_y0, x=0…84 quando suporte')

def bucket():
    im,d=art(37,35)
    ellipse(d,(3,30,34,34),(30,25,44,160))
    poly(d,[(1,9),(35,9),(31,30),(7,30)],'313547')
    for y in range(9,29):
        start=1+(y-9)//4;end=35-(y-9)//5
        for x in range(start,end+1):
            b=max(0,1-abs(x-12)/28)
            dot(d,(x,y),shade(mix('414858','8b8d8e',b*.79),rng.randrange(-5,6)))
    ellipse(d,(1,6,35,15),'bab2a1');ellipse(d,(3,8,33,13),'38465b');ellipse(d,(6,9,31,12),'647d8a')
    line(d,[(2,17),(4,5),(8,2),(22,1),(29,5),(33,13)],'453d50',2)
    line(d,[(4,9),(8,3),(22,2),(28,5)],'96877e')
    line(d,[(8,29),(31,29)],'686675');line(d,[(8,30),(30,30)],'35394d')
    output(im,'props','bucket','Balde de zinco, fundo no chão, boca y=9 para as gotas.','só colisão se marcada no Stage; sem borda de apoio')

def drain():
    im,d=art(48,18)
    rect(d,(0,0,47,17),'453746');rect(d,(1,1,46,14),'757480');rect(d,(4,4,43,12),'242b3f')
    for x in range(5,45,5):line(d,[(x,4),(x,12)],'676c80',2)
    line(d,[(0,0),(47,0)],'b9a897');line(d,[(1,15),(46,15)],'9a8590')
    for x in [2,44]:dot(d,(x,2),'cbbc9e')
    output(im,'props','drain','Ralo de ferro com flange, alinhado ao piso.','top_y0 x=0…47 quando apoio')

def pipe():
    im,d=art(44,104)
    line(d,[(8,0),(8,72),(13,82),(22,87),(43,87)],'292738',15)
    for k in range(11):
        col=mix('373747','969092',max(0,1-abs(3-k)/8)*.72)
        line(d,[(3+k,0),(3+k,71),(6+k,78),(19,81+k),(43,81+k)],col)
    for y in [14,39,64]:
        rect(d,(1,y,15,y+6),'4c4a5a');line(d,[(1,y),(14,y)],'a08c84');dot(d,(3,y+3),'d1a991')
    for x in [23,36]:
        rect(d,(x,77,x+5,96),'4d4555');line(d,[(x,78),(x,95)],'9b8784')
    for j in range(13):
        x=rng.randrange(4,14);y=rng.randrange(4,70)
        line(d,[(x,y),(x-1,y+3)],'9d746d')
    output(im,'props','pipe','Tubo oxidado: início x8,y0 e conexão à direita x43,y87.',pivot=[0,0])

def valve():
    im,d=art(56,62)
    rect(d,(23,25,34,61),'353449');line(d,[(24,25),(24,59)],'9c8a86')
    for y in [47,57]:
        rect(d,(18,y,38,y+4),'696270');line(d,[(18,y),(38,y)],'ad9790')
    ellipse(d,(6,6,47,45),'33283b');ellipse(d,(7,6,46,42),'94545a');ellipse(d,(9,6,45,39),'b66b5c')
    ellipse(d,(13,10,41,35),(0,0,0,0))
    for x,y in [(11,14),(40,12),(41,35),(13,35)]:
        line(d,[(27,25),(x,y)],'64464f',4);line(d,[(26,24),(x,y)],'c58769')
    ellipse(d,(21,18,33,32),'53414c');ellipse(d,(24,20,31,28),'c08568');dot(d,(26,21),'e7bc8e')
    output(im,'props','valve','Centro da roda x27/y25; base da haste no tubo.','interação definida por Stage')

def pendant():
    im,d=art(38,64)
    line(d,[(19,0),(19,37)],'372f46',3);line(d,[(18,0),(18,37)],'897176')
    rect(d,(14,32,24,39),'645461');line(d,[(14,32),(23,32)],'b09481')
    poly(d,[(10,37),(26,37),(35,44),(35,49),(3,49),(3,46)],'493848')
    poly(d,[(11,38),(25,38),(31,43),(5,45)],'89675e')
    rect(d,(3,48,35,49),'402f43')
    ellipse(d,(8,49,30,54),'e3b682');ellipse(d,(13,49,25,53),'fae7b3')
    output(im,'props','pendant','Pendente antigo. Cabo no y=0 e luz x19,y51.',pivot=[19,0])

def chimney():
    im,d=art(75,100)
    rect(d,(10,9,64,99),'433647')
    bricked(d,(12,10,60,99),'675262','453949')
    rect(d,(58,11,65,98),'4e3c4d');line(d,[(11,12),(11,98)],'9a7975')
    rect(d,(5,3,70,13),'654855');line(d,[(5,3),(69,3)],'a98b83')
    rect(d,(5,10,70,12),'463648')
    ellipse(d,(9,0,65,6),'73616b');ellipse(d,(14,1,61,4),'393042')
    for x in [19,27,43,56]:
        y=rng.randrange(17,64)
        line(d,[(x,y),(x+1,y+18)],'514350')
    output(im,'props','chimney','Chaminé assentada no telhado; não flutua nem funciona como plataforma.')

def trapdoor():
    im,d=art(88,24)
    poly(d,[(5,0),(82,0),(87,9),(0,9)],'9c867e')
    poly(d,[(8,1),(79,1),(82,7),(5,7)],'424151')
    for x in range(11,82,12):line(d,[(x,2),(x-4,7)],'68677a')
    rect(d,(0,9,87,14),'665b6a')
    line(d,[(0,9),(87,9)],'b49c87')
    rect(d,(3,15,83,19),'403649')
    rect(d,(36,4,51,6),'bda090')
    output(im,'props','trapdoor','Aro do alçapão, plano y=0 e encaixe na abertura da laje.','não produz colisão por si; comportamento vem do Stage',pivot=[44,0])

def shutter():
    im,d=art(50,85)
    rect(d,(0,0,49,84),'443447')
    rect(d,(1,1,48,83),'8c635d')
    for y in range(3,80,7):
        timber(d,3,y,44,7,'85645e')
        line(d,[(4,y+1),(45,y+1)],'ab826f')
    timber(d,2,1,5,82,'795662');timber(d,43,1,5,82,'614957')
    for y in [13,67]:
        rect(d,(0,y,8,y+4),'4f414f');dot(d,(5,y+1),'baa48e')
    line(d,[(18,25),(21,32),(18,39),(27,46),(23,55),(31,60)],'412d40',2)
    line(d,[(19,24),(23,33),(19,39),(29,47),(24,56)],'ba8d73')
    output(im,'props','shutter','Veneziana fragilizada e rachada; repouso ancorado; some ao quebrar.','retângulo de bloqueio vem do Stage')

def glow():
    im,d=art(58,90)
    for y in range(90):
        for x in range(58):
            dy=(y-28)*(1 if y>=28 else 1.65)
            r=hypot((x-29)*1.16,dy*.63)
            a=max(0,1-r/33)
            if a:dot(d,(x,y),(248,178,114,round(a*a*67)))
    output(im,'fx','windowglow','Centro x29/y28; luz da janela ou luminária atrás do herói.',pivot=[29,28])

if __name__=='__main__':
    sky();skyline();facade();interior('kitchen');interior('service');cellar();facade(True);tiles()
    cabinet();bucket();drain();pipe();valve();pendant();chimney();trapdoor();shutter();glow()
    meta=dict(id='CA-F09-ART-001',standard='CA-ART-STANDARD-001',format='PNG RGBA8 / 1 texel por unidade',assets=records)
    (ROOT/'design/ca_f09_art_001.json').write_text(json.dumps(meta,indent=2,ensure_ascii=False)+'\n')
    print(len(records),'assets de goteiras',sum((ROOT/r['png_path']).stat().st_size for r in records),'bytes')
