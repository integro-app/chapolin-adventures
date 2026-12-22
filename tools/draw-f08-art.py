#!/usr/bin/env python3
"""CA-F08: native side-on pixel materials and art. No inputs or resampling of other art."""
from pathlib import Path
from random import Random
from math import sin, hypot, cos, sqrt, pi
import hashlib
import json
from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parents[1]
TARGET = ROOT / 'assets/art/f08'
FAR = 'backgrounds/far'
MID = 'backgrounds/mid'
NEAR = 'backgrounds/near'
rng = Random(809)
records = []

def rgb(s):
    return tuple(bytes.fromhex(s.lstrip('#')))
def color(c):
    return rgb(c) if isinstance(c,str) else c
def mix(a,b,t):
    return tuple(round(x+(y-x)*max(0,min(1,t))) for x,y in zip(color(a),color(b)))
def shade(c,n):
    return tuple(max(0,min(255,x+n)) for x in color(c))
def canvas(w,h):
    return Image.new('RGBA',(w,h))
def rect(d,xy,c):
    d.rectangle(tuple(int(a) for a in xy),fill=color(c))
def poly(d,xy,c):
    d.polygon(xy,fill=color(c))
def line(d,xy,c,w=1):
    d.line(xy,fill=color(c),width=w)
def dot(d,xy,c):
    d.point(xy,fill=color(c))
def ellipse(d,xy,c):
    d.ellipse(xy,fill=color(c))

def finish(im,family,name,placement,contact='decorative_only',pivot=None):
    p=TARGET/family/(name+'.png')
    p.parent.mkdir(parents=True,exist_ok=True)
    im.save(p,optimize=True)
    layers={FAR:('far',.12), MID:('mid',.26), NEAR:('near/world_locked',1.0), 'tiles':('gameplay',1.0),'props':('gameplay',1.0),'fx':('fx',1.0)}
    layer,parallax=layers[family]
    records.append(dict(id=f'f08_{name}',version='1',family=family,stage_or_global='f08_bairro',
        png_path=str(p.relative_to(ROOT)),png_size=list(im.size),logical_size=list(im.size),pivot=pivot or [im.width//2,im.height],
        alpha='opaque' if im.getchannel('A').getextrema()==(255,255) else 'straight RGBA8',
        layer=layer,parallax=parallax,placement=placement,collision_or_decorative_only=contact,
        states=['static'],frames=1,fps=0,source_license='Original do projeto, desenhado para CA-F08',
        source_master_path='tools/draw-f08-art.py',approval={'status':'technical_qa','director':None},
        standard_revision='1.1', reference='CA-ART-MASTER-001 / CA-F07-NOITE-001',palette_family='pré-amanhecer: índigo, terracota, âmbar, verde petróleo',light_direction='upper_left',
        evidence={'file_qa':'PNG RGBA 1:1; SHA256 '+hashlib.sha256(p.read_bytes()).hexdigest(),'game_screenshot':None,'android_playtest':None,'visual_review':None},
        exception='Fachadas combinadas sem colisão por si; suas silhuetas servem à arquitetura atrás dos decks.' if family==NEAR else None))

def clouds_noise(x,y):
    # Coherent low-frequency clusters, not independent salt-and-pepper pixels.
    return (.44*sin(x*.036+y*.038)+.27*sin(x*.073-y*.078)+.20*sin(x*.141+y*.112)+.095*cos(x*.242-y*.318)+.049*sin(x*.379+y*.304))

def sky():
    im=canvas(1536,384); d=ImageDraw.Draw(im)
    for y in range(im.height):
        for x in range(im.width):
            rise=max(0,(x-195)/1340)
            h=max(0,min(1,(y-35)/315))
            top=mix('161b42','242749',rise*.5)
            low=mix('4c4a6c','bc776d',rise*.9)
            band=int((h*h)*24)/24
            c=mix(top,low,band)
            q=clouds_noise(x,y)
            support=max(0,1-abs(y-(170+21*cos(x*.006)+7*sin(x*.017)))/48)
            support=max(support,.72*max(0,1-abs(y-(93+22*sin(x*.005)+5*cos(x*.023)))/42))
            flank=.55+.45*max(.18,abs(cos((x+67)*.003)))
            amount=(q+.68*support)*support*flank
            if amount>.24:
                t=(amount-.24)*1.88
                cloud=mix('344567','74586f',rise)
                c=mix(c,cloud,min(.85,t))
                grad=q-clouds_noise(x-4,y-3)
                if grad>.02:
                    rim=mix('7185a4','c4918a',rise)
                    c=mix(c,rim,min(.31,t*.41)*(min(.134,grad)/.134))
                elif grad<-.041:
                    c=mix(c,'252842',min(.41,t*.50)*min(1,-grad/.15))
            dot(d,(x,y),c)
    for _ in range(122):
        x=rng.randrange(21,1250);y=rng.randrange(12,160)
        if clouds_noise(x,y)>.14 or rng.random()>1-x/2200:continue
        star=mix(im.getpixel((x,y))[:3],'cabca8',rng.uniform(.23,.62))
        dot(d,(x,y),star)
        if rng.random()<.07:
            for dx,dy in [(1,0),(-1,0),(0,-1),(0,1)]:
                dot(d,(x+dx,y+dy),mix(star,im.getpixel((x+dx,y+dy))[:3],.57))
    # Thin crescent with a one-pixel cool earthshine edge; no giant icon.
    for yy in range(-13,14):
        for xx in range(-13,14):
            if xx*xx+yy*yy<=158:
                x,y=362+xx,63+yy
                if (xx-6)**2+(yy+3)**2>147:
                    dot(d,(x,y),mix('b0a49b','e7ceae',max(0,(yy+14)/22)))
                elif xx*xx+yy*yy>=135:
                    dot(d,(x,y),mix(im.getpixel((x,y))[:3],'89758c',.24))
    finish(im,FAR,'sky','Pintura contínua; centro vertical com pouco deslocamento. Sem repetir.',pivot=[0,0])

def skyline():
    im=canvas(2240,280); d=ImageDraw.Draw(im)
    # Rounded hill clusters, separate from closer compressed silhouettes.
    for a,b,pal in [(131,32,('514462','3c385b')),(159,29,('44405f','363653'))]:
        points=[]
        for x in range(0,2241,4):
            y=a+round(b*(.31*sin(x*.0062+a)+.43*cos(x*.011+a)+.15*sin(x*.029+a)))
            points.append((x,y))
        poly(d,points+[(2240,280),(0,280)],pal[0])
        for k in range(3):
            line(d,[(x,y+k+1) for x,y in points],mix(pal[0],pal[1],(k+1)*.14))
    for z in range(3):
        x=-25
        while x<2240:
            w=rng.randint(28,99) if z!=1 else rng.randint(15,65)
            y=rng.randint(166,213)-z*2
            base_y=243+z*6
            if z==0 and rng.random()<.17:y-=42
            if z==2:y+=16
            rise=max(0,(x-100)/2100)
            walls=[('4d455c','514459'),('3a3a55','514259'),('312f48','483852')][z]
            c=shade(mix(*walls,rise),rng.randrange(-5,4))
            c2=shade(c,-10); roof=shade(c,-16)
            rect(d,(x,y,x+w,base_y),c)
            if rng.random()<.51:
                mid=x+rng.randrange(w//4,3*w//4+1)
                poly(d,[(x-2,y),(mid,y-rng.randint(8,17)),(x+w+3,y)],roof)
            else:
                rect(d,(x-1,y-3,x+w+2,y),roof)
            if rng.random()<.47:
                xp=x+rng.randrange(4,w-4)
                rect(d,(xp,y-10,xp+4,y),shade(c,-7))
                if rng.random()<.24:
                    line(d,[(xp+1,y-30),(xp+1,y-8)],c2)
                    for yy in [y-29,y-25,y-21]:
                        line(d,[(xp-5,yy),(xp+5,yy)],c2)
            for wy in range(y+9,base_y-6,12):
                for wx in range(x+6,x+w-6,10):
                    u=rng.random()
                    if u<.18:continue
                    rect(d,(wx,wy,wx+3,wy+4),c2)
                    if u>.84:
                        win=mix(c,'ce8667',.33+.11*z)
                        rect(d,(wx,wy+1,wx+1,wy+2),win)
            x+=w+rng.randint(-4,11)
    # Low distant haze never acts as a walking surface.
    for y in range(250,280):
        strength=(y-250)/30
        for x in range(2240):
            old=im.getpixel((x,y))
            fog=mix('2b2b43','574155',x/2240)
            dot(d,(x,y),mix(old[:3],fog,strength*.7) if old[3] else fog)
    finish(im,MID,'skyline','Vista contínua sem emenda: ancora inferior atrás da rua, .26 horizontal.',pivot=[0,280])

def weather(d,box,base,top=None,k=.10,windows=()):
    x,y,x1,y1=box
    for yy in range(y,y1+1):
        for xx in range(x,x1+1):
            c=mix(base,top or base,(.18+.35*(1-(yy-y)/max(1,y1-y))+.16*(1-(xx-x)/max(1,x1-x))))
            wall=qweather(xx,yy)
            level=(int(wall*3.2)*2+rng.choice([-1,0,0,0,1]))*k*8
            c=shade(c,round(level))
            for wx,wy,a in windows:
                dx=(xx-wx)*(0.73 if yy>wy else 1.1)
                dy=(yy-wy)*(1.0 if yy>wy else 1.8)
                ratio=max(0,1-hypot(dx,dy)/a)
                if ratio: c=mix(c,'e19d64',ratio*ratio*.52)
            dot(d,(xx,yy),c)

def qweather(x,y):
    return (.48*sin(x*.073+y*.056)+.19*cos(x*.15-y*.13)+.22*sin(x*.41+y*.29)+.10*sin(x*.82-y*.72))

def arche(d,x,y,w,h,wall,lit=False,metal=False):
    # Verticals and curved wedges belong within the facade itself.
    rad=w//2; cap=y+rad
    dark='211f34'; frame=shade(wall,17); recess=shade(wall,-31)
    ellipse(d,(x-6,y-6,x+w+6,y+w+6),frame)
    rect(d,(x-6,cap,x+w+6,y+h),frame)
    for deg in range(190,360,20):
        theta=deg*pi/180
        p=[(x+rad+round(cos(theta)*(rad+off)),cap+round(sin(theta)*(rad+off))) for off in range(1,8)]
        line(d,[p[0],p[-1]],shade(wall,-12))
    ellipse(d,(x,y,x+w,cap+rad),recess); rect(d,(x,cap,x+w,y+h),recess)
    ellipse(d,(x+3,y+3,x+w-3,cap+rad-3),dark); rect(d,(x+3,cap,x+w-3,y+h),dark)
    if lit:
        for yy in range(cap+4,y+h):
            c=mix('714438','c28e59',(yy-cap)/max(1,y+h-cap))
            rect(d,(x+9,yy,x+w-7,yy),c)
        for i in range(12,w-6,12):
            rect(d,(x+i,cap+4,x+i+1,y+h),shade(wall,-20))
        rect(d,(x+4,y+h-5,x+w-2,y+h),shade(wall,19))
    if metal:
        for j in range(x+5,x+w-2,7):
            rect(d,(j,cap,j+1,y+h-2),'424456')
            line(d,[(j,cap),(j,y+h-3)],'666174')
        rect(d,(x+3,cap+24,x+w-3,cap+27),'505367')
        rect(d,(x+3,y+h-11,x+w-3,y+h-8),'505367')

def window(d,x,y,w,h,plaster,on=False,shutter=False,balcony=False):
    rect(d,(x-3,y-3,x+w+3,y+h+4),shade(plaster,13))
    rect(d,(x-1,y-1,x+w+2,y+h+2),shade(plaster,-27))
    rect(d,(x,y,x+w,y+h),'242438')
    for j in range(1,h-1):
        if on:
            c=mix('7f4f48','ecb474',j/max(1,h-1))
        else:
            c=mix('304064','22263f',j/max(1,h-1))
        rect(d,(x+2,y+j,x+w-2,y+j),c)
    for dx in [3,w//2,w-3]:
        c='624741' if on else '3c3e52'
        for yy in range(y+1,y+h-1,7):
            v=shade(c,(yy-y)//8)
            rect(d,(x+dx,yy,x+dx+1,min(y+h,yy+7)),v)
    rect(d,(x+1,y+h//2,x+w-1,y+h//2+1),'584041' if on else '4d4a5e')
    for _ in range(w*2):
        xx=rng.randrange(x+4,x+w-2); yy=rng.randrange(y+4,y+h-2)
        if abs(xx-x-w//2)<2 or abs(yy-y-h//2)<2:continue
        cc=mix('9a6b51','f6c482',rng.random()*.64) if on else mix('2c3551','526383',rng.random()*.48)
        line(d,[(xx,yy),(min(x+w-2,xx+rng.randint(0,3)),yy)],cc)
    rect(d,(x-4,y+h,x+w+4,y+h+2),shade(plaster,24))
    rect(d,(x-3,y+h+3,x+w+3,y+h+5),shade(plaster,-13))
    if shutter:
        for sx in [x-13,x+w+3]:
            rect(d,(sx,y,sx+9,y+h),'304851')
            rect(d,(sx+1,y+1,sx+7,y+h-2),'52615e')
            for sy in range(y+4,y+h-2,3):
                rect(d,(sx+2,sy,sx+7,sy+1),'374d55')
    if balcony:
        rect(d,(x-10,y+h+5,x+w+10,y+h+9),shade(plaster,6))
        for bx in range(x-8,x+w+8,6):
            rect(d,(bx,y+h-12,bx+1,y+h+5),'332d42')
        rect(d,(x-9,y+h-12,x+w+9,y+h-10),'4b3e52')

def shutter_door(d,x,y,w,h,base):
    rect(d,(x-6,y-6,x+w+6,y+h-1),shade(base,11))
    rect(d,(x-3,y-2,x+w+3,y+h-1),shade(base,-20))
    for j in range(h):
        c=mix('4b5e63','293d4c',j/h)
        rect(d,(x,y+j,x+w,y+j),c)
    for j in range(4,h,6):
        rect(d,(x,y+j,x+w,y+j+1),'293444')
        rect(d,(x,y+j+2,x+w,y+j+2),'697677')
    rect(d,(x+w//2-6,y+h-24,x+w//2+5,y+h-20),'23283b')
    line(d,[(x+w//2-4,y+h-23),(x+w//2+4,y+h-23)],'9a897b')
    rect(d,(x-7,y+h-3,x+w+7,y+h-1),shade(base,18))

def cornice(d,x,y,x1,base):
    rect(d,(x,y,x1,y+2),shade(base,21))
    rect(d,(x,y+3,x1,y+6),shade(base,7))
    rect(d,(x+2,y+7,x1-2,y+10),shade(base,-21))
    for xx in range(x+2,x1-3,12):
        rect(d,(xx,y+3,xx+1,y+8),shade(base,-7))
        dot(d,(xx+2,y+3),shade(base,14))

def roof_plane(d,x,x1,y,base):
    for row in range(5):
        sy=y+row*5
        ax=x+max(0,4-row);bx=x1-max(0,4-row)
        rect(d,(ax,sy,bx,sy+3),shade(base,row*2))
        for xx in range(ax-12+(row*7)%15,bx+1,15):
            sx=max(ax,xx);ex=min(xx+13,bx)
            if sx>ex:continue
            col=shade(base,rng.randrange(-8,11)+row)
            rect(d,(sx,sy+1,ex,sy+3),col)
            line(d,[(sx,sy+1),(ex,sy+1)],shade(col,8))
            line(d,[(sx,sy+2),(sx,sy+4)],shade(col,-13))
        rect(d,(ax,sy+4,bx,sy+4),shade(base,-16))
    rect(d,(x,y+24,x1,y+26),shade(base,12))
    rect(d,(x+2,y+27,x1-2,y+28),shade(base,-18))

def facade(name):
    im=canvas(384,220); d=ImageDraw.Draw(im)
    themes={
      'row':[(3,139,37,'826166','b58473'),(144,273,53,'78646b','b29a86'),(277,380,68,'657275','aa9381')],
      'station':[(1,110,55,'695762','ab7a6e'),(109,281,35,'605461','9b7979'),(279,382,44,'695760','aa7b6f')],
      'tower':[(0,124,35,'735c65','a37670'),(125,266,2,'635666','97817e'),(268,383,39,'796168','a57369')],
      'square':[(0,98,62,'655c66','ae8b78'),(100,270,29,'876165','c08d75'),(272,383,58,'75586a','ae8380')]
    }
    bays=themes[name]
    for i,(x,x1,y,wall,light) in enumerate(bays):
        ww=x1-x; top=y+18; wx=x+ww//2; wy=top+48; base=rgb(wall)
        rect(d,(x,top,x1,219),shade(base,-18))
        weather(d,(x+3,top+1,x1-5,216),base,light,.39,[(wx,wy+30,98)] if i!=2 or name=='square' else [])
        roof_plane(d,x,x1,y, rgb('3c575f') if (name,i) in [('row',2),('tower',0),('tower',2),('square',2)] else rgb('634753'))
        rect(d,(x+2,top+11,x+3,217),shade(base,12))
        rect(d,(x1-3,top+11,x1-1,219),shade(base,-22))
        cornice(d,x+3,top+12,x1-3,base)
        # Horizontal street skirting is quiet; bright collision ledges drawn in runtime.
        for row in range(4):
            sy=202+row*4
            rect(d,(x+4,sy,x1-5,sy+3),shade(base,-8-row*3))
            for xx in range(x+4+row%2*6,x1-5,13):
                line(d,[(xx,sy),(xx,sy+2)],shade(base,-19-row*2))
        if name=='row':
            w=28 if i==2 else 32
            window(d,x+13,top+36,w,33,base,on=i!=1,shutter=True,balcony=i==0)
            window(d,x1-w-16,top+36,w,33,base,on=i==1,shutter=True,balcony=i==1)
            arche(d,x+ww//2-17,134,36,85,base,lit=i!=1)
            if i==0:
                window(d,x+14,151,24,30,base,on=False)
            if i==1:
                shutter_door(d,x1-39,160,25,59,base)
            if i==2:
                window(d,x+13,164,17,24,base,on=True)
        elif name=='station':
            if i==1:
                window(d,x+18,top+40,44,28,base,on=True)
                window(d,x1-62,top+40,43,28,base,on=True)
                arche(d,x+48,122,74,97,base,metal=True)
                rect(d,(x+58,110,x+112,118),'473d51')
                rect(d,(x+63,112,x+109,115),'7e6569')
                # Raised brass identification motif, not text or a billboard.
                rect(d,(x+82,105,x+92,111),'9d806f')
                ellipse(d,(x+84,106,x+90,110),'525a5f')
            else:
                window(d,x+29,top+40,36,30,base,on=not i)
                shutter_door(d,x+25,152,48,67,base)
        elif name=='tower':
            window(d,x+15,top+38,33,29,base,on=i==0)
            window(d,x1-52,top+38,34,31,base,on=i==1,balcony=True)
            window(d,x+17,top+94,29,35,base,on=i==1)
            arche(d,x+ww//2-18,145,40,74,base,lit=i==2)
            if i==1:
                # Bell tower louvres at the upper edge.
                for sx in [x+12,x+ww//2-18,x1-48]:
                    rect(d,(sx,y+29,sx+36,y+52),'46384c')
                    for dy in range(6):
                        rect(d,(sx+1,y+31+dy*3,sx+34,y+31+dy*3),'775c60')
        else:
            if i==1:
                for n in [-1,0,1]:
                    window(d,x+ww//2+n*49-15,top+39,30,34,base,on=n!=1,balcony=n==0)
                arche(d,x+ww//2-24,126,51,93,base,lit=True)
                for sx in [x+16,x1-40]:
                    window(d,sx,150,25,41,base,on=True)
            else:
                window(d,x+17,top+41,27,28,base,on=True,shutter=True)
                arche(d,x+ww//2-14,154,34,65,base,metal=i==2)
        # Pipes physically connect the gutter and street, with brackets and base elbow.
        rx=x1-8
        rect(d,(rx,y+25,rx+2,217),'383949');line(d,[(rx,y+29),(rx,213)],'676577')
        for ry in range(y+34,217,26):
            rect(d,(rx-2,ry,rx+3,ry+1),'524a60')
        line(d,[(rx,213),(rx-5,218),(rx-10,218)],'505160',2)
        for _ in range(31):
            cx=rng.randrange(x+8,x1-9);cy=rng.randrange(175,200)
            if abs(cx-wx)<ww//4:continue
            dot(d,(cx,cy),shade(base,rng.randrange(-12,10)))
    finish(im,NEAR,'facade_'+name,'Pé no meio-fio y=300; ordem arquitetônica por setor; não amarrar aos saltos.')

def tiles():
    # All tiles are evaluated at native res and begin at the exact contact line.
    for name,h,b,pale in [('asphalt',48,'3b3b50','79717a'),('sidewalk',32,'5c545e','9a8a87'),
                          ('roof',24,'435662','849391'),('masonry',64,'533b49','9c6763'),('catwalk',24,'343f54','859099')]:
        im=canvas(64,h);d=ImageDraw.Draw(im)
        if name=='asphalt':
            weather(d,(0,0,63,h-1),b,'4e4a5b',.43)
            for y in range(h-4):
                for x in range(64):
                    n=rng.random()
                    if n>.972: dot(d,(x,y),shade(rgb(b),rng.randrange(10,21)))
                    elif n>.939: dot(d,(x,y),shade(rgb(b),-rng.randrange(4,13)))
            rect(d,(0,0,63,0),'898081');rect(d,(0,1,63,2),'625a66')
            line(d,[(0,8),(6,8),(8,9),(13,9)],'68616c')
            rect(d,(0,14,63,14),'343246')
            for xx in range(4,63,11):line(d,[(xx,26),(xx+4,27)],'514e60')
        elif name=='sidewalk':
            for j in range(3):
                y=1+j*10;shift=0 if j!=1 else 8
                for dx in range(-16,64,16):
                    x=max(0,dx+shift);x1=min(63,dx+shift+15)
                    if x>x1:continue
                    stone=shade(rgb(b),rng.randrange(-7,12)-j*5)
                    weather(d,(x,y,x1,min(h-1,y+9)),stone,shade(stone,8),.20)
                    rect(d,(x,y,x1,y),shade(stone,16))
                    dot(d,(x,y+1),shade(stone,18))
                    if dx+shift>=0:line(d,[(x,y+2),(x,y+8)],shade(stone,-12))
                    line(d,[(x,y+9),(x1,y+9)],shade(stone,-18))
            rect(d,(0,0,63,0),pale)
        elif name=='roof':
            for j in range(4):
                y=j*6;shift=(j%2)*8
                for dx in range(-16,64,16):
                    x=max(0,dx+shift);x1=min(63,dx+shift+15)
                    if x>x1:continue
                    col=shade(rgb(b),rng.randrange(-6,9)+j)
                    rect(d,(x,y,x1,y+5),col)
                    line(d,[(x,y+1),(x1,y+1)],shade(col,13))
                    line(d,[(x,y+5),(x1,y+5)],shade(col,-18))
                    if dx+shift>=0:line(d,[(x,y+2),(x,y+4)],shade(col,-18))
                    for _ in range(4):
                        px=rng.randrange(x,x1+1)
                        dot(d,(px,y+rng.randint(2,4)),shade(col,rng.randrange(-5,9)))
            rect(d,(0,0,63,0),pale)
        elif name=='masonry':
            for j in range(8):
                y=j*8; shift=(j%2)*8
                for dx in range(-16,64,16):
                    x=max(0,dx+shift);x1=min(63,dx+shift+15)
                    if x>x1:continue
                    col=shade(rgb(b),rng.randrange(-10,12))
                    weather(d,(x,y,x1,y+7),col,shade(col,14),.43)
                    rect(d,(x,y,x1,y),shade(col,9))
                    rect(d,(x,y+7,x1,y+7),'382d41')
                    if dx+shift>=0:line(d,[(x,y+1),(x,y+6)],'392d40')
                    if rng.random()<.38:
                        tx=rng.randrange(x,x1+1)
                        dot(d,(tx,y+2),shade(col,20))
        else:
            rect(d,(0,0,63,3),pale)
            rect(d,(0,3,63,6),'657383');rect(d,(0,7,63,11),b)
            line(d,[(0,12),(63,12)],'24293d',2)
            for x in range(0,64,16):
                line(d,[(x,20),(x+15,10)],'252b41',5)
                line(d,[(x,18),(x+14,9)],'627584',2)
                line(d,[(x+2,18),(x+12,12)],'415063')
                for y in [2,8]:dot(d,(x+4,y),'a7a3a0')
            rect(d,(0,20,63,22),'435166');rect(d,(0,23,63,23),'292e44')
        finish(im,'tiles',name,'Módulo nativo repetido e cortado, nunca alongado.','top_y0 se usado em superfície medida' if name!='masonry' else 'decorative_only salvo base definida na geometria',pivot=[0,0])

def grain(d,x0,x1,y0,y1,c,count,delta=11):
    for _ in range(count):
        x=rng.randint(x0,x1); y=rng.randint(y0,y1)
        dot(d,(x,y),shade(color(c),rng.randrange(-delta,delta+1)))

def bench():
    im=canvas(106,52);d=ImageDraw.Draw(im)
    ellipse(d,(1,46,103,51),(31,26,47,124))
    for x in [12,83]:
        poly(d,[(x,29),(x+9,29),(x+4,45),(x+8,50),(x-4,50),(x-3,47)],'2f3145')
        line(d,[(x,30),(x-2,46),(x-3,49)],'676777',2)
        line(d,[(x+5,34),(x+8,12),(x+10,4)],'403645',4)
    line(d,[(13,39),(89,39)],'49373f',3)
    rect(d,(7,4,98,28),'392a3b')
    for y in [5,12,19,27]:
        rect(d,(5,y,97,y+5),'755054')
        rect(d,(5,y,97,y+1),'a77864')
        grain(d,9,94,y+2,y+4,'79514c',40,19)
        rect(d,(97,y+1,99,y+5),'49363f')
        for x in [11,93]:dot(d,(x,y+2),'c49d76')
    poly(d,[(3,32),(98,32),(102,37),(6,37)],'a8735e')
    line(d,[(5,32),(97,32)],'c1906f')
    rect(d,(6,37,102,39),'654454')
    for x in [14,91]:
        line(d,[(x,29),(x+1,23),(x+10,22),(x+12,26),(x+12,34)],'392f41',4)
        line(d,[(x-1,28),(x,24),(x+9,22)],'868075')
    finish(im,'props','bench','Pés no piso; assento visível y=32.','top_y32 apenas se coincidir com geometria')

def mailbox():
    im=canvas(34,58);d=ImageDraw.Draw(im)
    ellipse(d,(5,51,29,57),(34,27,43,132))
    rect(d,(14,26,20,54),'474256');line(d,[(14,27),(14,53)],'79717b')
    rect(d,(9,52,25,55),'4d4554')
    poly(d,[(1,9),(5,4),(25,4),(30,7),(32,13),(32,29),(1,29)],'343245')
    poly(d,[(2,10),(7,5),(25,5),(29,8),(29,10)],'a17b72')
    weather(d,(3,11,29,27),'74505b','bd7c72',.27)
    rect(d,(6,13,25,18),'4d3444');rect(d,(8,14,23,16),'2e2b3e')
    rect(d,(10,21,21,24),'b2a08f');dot(d,(15,22),'6d5863')
    rect(d,(27,11,29,28),'5b394a')
    finish(im,'props','mailbox','Correio de pedestal anos 1970; base no meio-fio.')

def planter():
    im=canvas(72,45);d=ImageDraw.Draw(im)
    ellipse(d,(3,36,68,44),(26,25,40,138))
    # Small arid plants; clustered olive foliage reads as decorative.
    for bx,by,h in [(17,19,13),(34,16,15),(51,20,12),(60,21,8)]:
        for q in range(10):
            dx=rng.randrange(-8,9); dy=rng.randrange(-h,-2)
            line(d,[(bx,by+3),(bx+dx,by+dy)],rng.choice(['4a5150','6b6860','81816a','3f4c50']),rng.choice([1,2,2]))
    poly(d,[(5,20),(67,20),(62,39),(10,39)],'675b66')
    for j in range(19):
        y=20+j; dx=j//4
        col=mix('a68d79','625864',j/19)
        rect(d,(5+dx,y,67-dx,y),col)
    rect(d,(3,20,68,21),'c1a48a');rect(d,(3,22,69,25),'89757a')
    rect(d,(7,19,64,19),'5b494d')
    for x in [12,22,31,42,55,62]:
        line(d,[(x,26),(x-1,35)],'746575')
        dot(d,(x+1,27),'b8957d')
    rect(d,(11,39,61,41),'504a63')
    finish(im,'props','planter','Base no passeio; borda de pedra y=20.','top_y20 apenas se coincidir com geometria')

def cistern():
    im=canvas(60,68);d=ImageDraw.Draw(im)
    ellipse(d,(0,59,59,67),(21,23,37,142))
    poly(d,[(4,12),(55,12),(58,23),(55,56),(50,62),(10,62),(4,55),(1,24)],'293343')
    for y in range(10,61):
        for x in range(3,57):
            if (y>53 and not 7+(y-53)//2<=x<=53-(y-53)//2):continue
            if y<17 and not 7<=x<=53:continue
            brightness=max(0,1-abs(x-18)/42)
            c=mix('34445a','81837b',brightness*.69)
            v=4*sin(x*.4+y*.13)+qweather(x,y)*8-rng.randrange(3)
            dot(d,(x,y),shade(c,round(v)))
    poly(d,[(3,5),(56,5),(57,10),(52,18),(9,18),(2,10)],'323b51')
    poly(d,[(3,5),(56,5),(55,10),(50,15),(11,15),(4,10)],'8c8b81')
    poly(d,[(9,7),(50,7),(48,11),(14,12)],'65707a')
    line(d,[(3,5),(56,5)],'b2a591')
    ellipse(d,(15,7,27,13),'353a50')
    ellipse(d,(16,7,26,9),'bab09a')
    for y in [24,47,58]:
        rect(d,(4,y,55,y+3),'343d51');line(d,[(6,y),(50,y)],'8a8b83')
        dot(d,(10,y+2),'c7b6a1');dot(d,(47,y+2),'aa9c90')
    for i in range(10):
        x=rng.randint(9,48);y=rng.randint(24,47)
        line(d,[(x,y),(x-1,y+3)],rng.choice(['a06f63','535a68','687378']))
    finish(im,'props','cistern','Base no porão; plano de contato da tampa y=5.','top_y5 apenas se coincidir com geometria')

def pipe():
    im=canvas(44,104);d=ImageDraw.Draw(im)
    # 90 degree elbow under pressure; overlapping flanges and cast iron.
    line(d,[(7,0),(7,70),(7,79),(15,88),(43,88)],'212638',14)
    for k in range(10):
        t=13+k*2
        c=mix('343e50','849397',max(0,1-abs(k-3)/8))
        line(d,[(2+k,0),(2+k,73),(5+k,80),(16,82+k),(43,82+k)],c)
    for y in [16,43,65]:
        rect(d,(0,y,14,y+6),'555362');line(d,[(0,y),(14,y)],'a19384');dot(d,(1,y+3),'baa998')
        rect(d,(0,y+6,14,y+7),'252a3d')
    for x in [25,39]:
        rect(d,(x,79,x+3,95),'596672');line(d,[(x,79),(x,95)],'a6a398');dot(d,(x+1,91),'c0aa91')
    finish(im,'props','pipe','Conectar o tubo no alto e a ponta direita a parede ou válvula.',pivot=[0,0])

def valve():
    im=canvas(56,62);d=ImageDraw.Draw(im)
    rect(d,(24,24,32,60),'323b50');rect(d,(25,28,27,58),'86807c')
    for y in [44,56]:
        rect(d,(19,y,37,y+3),'4d5964')
        rect(d,(20,y,31,y),'a5a091')
    for cx in [(27,25)]:
        ellipse(d,(10,7,45,42),'292638');ellipse(d,(11,6,44,39),'864849')
        ellipse(d,(12,6,42,37),'aa5850')
        ellipse(d,(15,10,39,33),(0,0,0,0))
        ellipse(d,(38,17,43,26),'a55549');line(d,[(14,13),(18,9),(36,9)],'e1936a')
        for ex,ey in [(14,12),(41,11),(40,34),(15,34)]:
            line(d,[cx,(ex,ey)],'6b3c49',3)
            line(d,[(cx[0]-1,cx[1]-1),(ex,ey)],'b76b5b')
        ellipse(d,(22,19,34,31),'393646');ellipse(d,(23,19,31,27),'c18168');ellipse(d,(26,21,29,24),'e2b085')
    finish(im,'props','valve','Acionamento no centro da roda y=24; haste assentada no tubo.','interação definida pelo Stage',pivot=[28,62])

def pendant():
    im=canvas(38,64);d=ImageDraw.Draw(im)
    line(d,[(18,0),(18,34)],'312e43',3);line(d,[(17,0),(17,34)],'716775')
    rect(d,(13,30,24,35),'453b4b');rect(d,(13,30,22,31),'8f776f')
    poly(d,[(8,35),(27,35),(35,45),(2,45)],'473d50')
    poly(d,[(10,35),(23,35),(28,40),(8,42),(2,45),(34,44),(26,37)],'74636c')
    rect(d,(2,45,35,47),'302f45')
    ellipse(d,(7,46,30,51),'b08671');ellipse(d,(11,46,26,50),'faf0b7')
    rect(d,(6,46,31,46),'dcb587')
    finish(im,'props','pendant','Cabo começa no teto y=0; emissor no centro y=49.',pivot=[19,0])

def streetlamp():
    im=canvas(43,129);d=ImageDraw.Draw(im)
    ellipse(d,(6,118,39,127),(22,23,38,145))
    rect(d,(20,33,24,123),'2b3448');line(d,[(20,36),(20,122)],'627279')
    rect(d,(16,111,28,124),'3a4254');line(d,[(16,111),(27,111)],'79817e');rect(d,(12,123,33,126),'444556')
    rect(d,(18,44,26,48),'414456');rect(d,(17,46,27,47),'6e6f78')
    poly(d,[(9,16),(16,7),(23,2),(29,7),(36,16)],'3b3b4d')
    line(d,[(11,15),(16,8),(22,4)],'77777d',2)
    poly(d,[(9,16),(35,16),(31,34),(13,34)],'2b2f43')
    poly(d,[(11,17),(33,17),(30,33),(14,33)],'bd8768')
    poly(d,[(13,17),(24,17),(23,32),(16,32)],'ffe0a1')
    poly(d,[(26,17),(32,17),(29,33),(25,33)],'db9a64')
    line(d,[(11,17),(15,33),(30,33),(34,17),(11,17)],'62525b')
    rect(d,(13,34,31,36),'3b394d')
    finish(im,'props','streetlamp','Pé y=125, luz no centro x=22 y=23.')

def gate():
    im=canvas(88,110);d=ImageDraw.Draw(im)
    for x in [0,80]:
        rect(d,(x,0,x+7,109),'353b50');line(d,[(x,0),(x,108)],'88908f');rect(d,(x,0,x+7,3),'626b78')
    for x in range(10,80,8):
        poly(d,[(x-1,14),(x+1,10),(x+3,14),(x+3,106),(x-1,106)],'353b50')
        line(d,[(x,14),(x,105)],'7c8388')
    for y in [25,81,103]:
        rect(d,(7,y,80,y+4),'454c60');line(d,[(7,y),(80,y)],'898a85')
        for x in range(13,81,8):dot(d,(x,y+2),'b1a18c')
    rect(d,(31,69,52,77),'5b5664');line(d,[(32,69),(52,69)],'a59b8c')
    rect(d,(40,70,43,75),'9b7a71')
    finish(im,'props','gate','Barras suportadas por ombreiras; base y=110; abrir/ocultar via estado real.','retângulo dedicado no Stage, quando fechado')

def water():
    im=canvas(64,32);d=ImageDraw.Draw(im)
    for y in range(32):
        c=mix('4d7782','26384e',y/30)
        rect(d,(0,y,63,y),c)
    for n in range(60):
        x=rng.randrange(64);y=rng.randrange(1,31);w=rng.randint(2,13)
        col=mix('738c91','30516b',y/30+rng.uniform(-.15,.35))
        for xx in range(x,x+w):
            dot(d,(xx%64,y),col)
    for x in range(64):
        dot(d,(x,0),mix('829c9d','aac2b7',.5+.5*sin(x*pi/16)))
    finish(im,'tiles','water','Faixa de lâmina d’água sem colisão lisa.','volume de água/dano quando indicado pelo Stage',pivot=[0,0])

def tree():
    im=canvas(120,167);d=ImageDraw.Draw(im)
    ellipse(d,(37,153,87,166),(29,26,38,148))
    poly(d,[(52,164),(58,145),(57,106),(51,74),(65,74),(66,105),(71,143),(77,163)],'514052')
    line(d,[(56,158),(60,144),(62,110),(57,76)],'836267',2)
    for end in [(28,46),(35,68),(91,42),(85,84),(59,35),(103,59),(18,66)]:
        line(d,[(63,111),(62,89),end],'4c3e51',5)
        line(d,[(60,109),(59,86),end],'745664',2)
    clusters=[(21,62,23,20),(33,37,25,27),(54,32,29,28),(78,38,33,31),(98,63,20,24),(78,74,34,25),(60,87,29,22),(37,84,29,22),(21,82,20,16)]
    for layer in range(3):
        for ax,ay,w,h in clusters:
            dx=rng.randint(-4,4);dy=rng.randint(-3,3)
            n=13
            points=[]
            for i in range(n):
                q=i*2*pi/n
                f=rng.uniform(.83,1.10)*(1-layer*.10)
                points.append((int(ax+dx+cos(q)*w*f),int(ay+dy+sin(q)*h*f)))
            poly(d,points,shade(rgb(['31384a','414c56','545d5d'][layer]),rng.randrange(-6,7)))
    # Small shaded leaf clusters, lit from the left; keep the margins darker.
    for k in range(210):
        x=rng.randrange(2,117); y=rng.randrange(5,105)
        old=im.getpixel((x,y))
        if old[3]!=255 or old[2]<old[0] or max(old[:3])<70:continue
        rx=rng.randint(2,7);ry=rng.randint(1,4)
        l=(1-x/120)*.57+(1-y/120)*.43
        base=mix('445558','7c7b66',l*l*.82)
        if rng.random()<.26:base=shade(base,-rng.randint(5,16))
        for dy in range(-ry,ry+1):
            for dx in range(-rx,rx+1):
                xx=x+dx;yy=y+dy
                if not 0<=xx<120 or not 0<=yy<167 or (dx/rx)**2+(dy/ry)**2>rng.uniform(.68,1.30):continue
                prev=im.getpixel((xx,yy))
                if prev[3]!=255 or prev[2]<prev[0] or max(prev[:3])<67:continue
                band=max(-3,min(5,-2*dy-dx))
                dot(d,(xx,yy),mix(prev[:3],shade(base,band),.75))
    finish(im,'props','tree','Árvore da praça; tronco visual toca o chão; folhagem nunca é plataforma.')

def fountain():
    im=canvas(174,102);d=ImageDraw.Draw(im)
    ellipse(d,(1,78,172,101),(27,22,39,170))
    poly(d,[(5,71),(168,71),(158,91),(148,97),(24,97),(14,91)],'4b4557')
    ellipse(d,(4,58,169,88),'726977')
    ellipse(d,(8,59,164,83),'b49a8a')
    ellipse(d,(13,61,160,81),'514d62')
    ellipse(d,(16,63,157,80),'526a79')
    ellipse(d,(17,64,153,75),'718d90')
    for x in range(18,151,15):line(d,[(x,68+(x%4)),(x+7,68+(x%4))],'99a6a0')
    for x in [24,39,56,76,96,116,133,150]:
        line(d,[(x,85),(x+1,94)],'655c6b')
        dot(d,(x+2,86),'a08a82')
    rect(d,(76,43,94,67),'696574');rect(d,(77,43,82,65),'a98f80')
    rect(d,(91,43,95,67),'514f63')
    poly(d,[(63,36),(108,36),(103,48),(69,48)],'7d6f76');ellipse(d,(62,30,109,41),'ac968a')
    ellipse(d,(67,31,105,38),'526779')
    ellipse(d,(71,33,100,37),'718b91')
    rect(d,(82,18,89,32),'817581');ellipse(d,(79,11,92,20),'aca091')
    for x in [55,65,105,119]:
        for i in range(9):
            t=i/11
            xx=round(85+(x-85)*t); y=round(11+53*t*t)
            if rng.random()>.15: dot(d,(xx,y),rng.choice(['91adb4','7b9ea7','bdd0c6']))
    finish(im,'props','fountain','Praça central; base da bacia no calçamento.','borda não é apoio salvo geometria específica')

def glow():
    im=canvas(58,90);d=ImageDraw.Draw(im)
    for y in range(90):
        for x in range(58):
            dy=(y-29)*(1 if y>=29 else 1.65)
            r=hypot((x-29)*1.21,dy*.64)
            a=max(0,1-r/31)
            if a>0:dot(d,(x,y),(244,168,101,round(a*a*55)))
    finish(im,'fx','windowglow','Centro luminoso x=29,y=29; sobre arquitetura, não sobre boneco.',pivot=[29,29])

if __name__=='__main__':
    sky()
    skyline()
    for name in ['row','station','tower','square']:facade(name)
    tiles()
    bench();mailbox();planter();cistern();pipe();valve();pendant();streetlamp();gate();water();tree();fountain();glow()
    out=ROOT/'design/ca_f08_art_001.json'
    out.write_text(json.dumps(dict(id='CA-F08-ART-001',format='PNG RGBA8 / 1 texel por unidade',assets=records),indent=2,ensure_ascii=False)+'\n')
    print(f'CA-F08: {len(records)} peças originais, {sum(int((ROOT/r["png_path"]).stat().st_size) for r in records)} bytes')
