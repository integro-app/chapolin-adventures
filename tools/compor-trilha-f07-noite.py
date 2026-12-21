#!/usr/bin/env python3
"""Render four original F07 nighttime recordings (Python + NumPy, no samples)."""
from pathlib import Path
import wave
import numpy as np

SR = 16000
OUT = Path(__file__).resolve().parent.parent / "assets/audio/ca_f07_audio_001"
# Harmonic masks (frequencies above Nyquist are omitted), attack, release, sustain.
VOICES = {
    "bow": ([1, .31, .17, .11, .066], .13, .27, .8),
    "cello": ([1, .48, .17, .10, .08], .019, .16, .16),
    "reed": ([1, .12, .37, .035, .12, .018, .03], .037, .11, .62),
    "cup": ([1, .56, .35, .16, .064, .034], .027, .11, .48),
    "celeste": ([1, .14, .11, .05], .012, .19, .16),
    "brush": ([1, .18, .055, .015], .012, .15, .20),
}

class Score:
    def __init__(self, bpm, beats, seed, loop=True):
        self.sec = 60/bpm
        self.x = np.zeros(round(SR*beats*self.sec))
        self.rng = np.random.default_rng(seed)
        self.loop = loop

    def put(self, beat, x):
        start = round(beat*self.sec*SR)
        idx = start + np.arange(x.size)
        if self.loop:
            np.add.at(self.x, idx % self.x.size, x)
        else:
            valid = (idx >= 0) & (idx < self.x.size)
            self.x[idx[valid]] += x[valid]

    def tone(self, beat, beats, pitch, voice, velocity):
        h, at, rel, sus = VOICES[voice]
        length = beats*self.sec
        t = np.arange(round(SR*(length+rel)))/SR
        freq = 440*2**((pitch-69)/12)
        vibrato = np.sin(2*np.pi*4.3*t+.3)*(.015 if voice in ("bow","reed") else .009)
        scooped = .07*np.exp(-t*34) if voice=="cup" else 0
        phase=2*np.pi*freq*t + vibrato + scooped
        a=np.clip(t/at,0,1)
        r=np.clip((length+rel-t)/rel,0,1)
        e=a*a*(3-2*a)*r*r*(3-2*r)*(sus+(1-sus)*np.exp(-t*7))
        y=np.zeros_like(t)
        for i,g in enumerate(h,1):
            if freq*i < SR*.45:
                brightness= .50+.50*np.exp(-t*13) if (i>=3 and voice=="cup") else 1.
                y+=g*np.sin(i*phase+.23*(i-1))*brightness
        if voice=="celeste":
            y+=.105*np.sin(2*np.pi*freq*2.76*t)*np.exp(-t*36)
        if voice=="reed":
            n=self.rng.normal(0,.028,t.size)
            y+=(n+np.roll(n,1))*(.23+.77*np.exp(-t*22))
        self.put(beat,y*e*velocity/sum(h))

    def hit(self, beat, kind, vel):
        t=np.arange(round(.16*SR))/SR
        n=self.rng.normal(0,.5,t.size)
        if kind=="wood":
            z=(np.sin(2*np.pi*454*t)+.23*np.sin(2*np.pi*873*t)+.18*n)*np.exp(-t*62)
        elif kind=="snare":
            z=(.66*n+.19*np.sin(2*np.pi*110*t))*np.exp(-t*31)
        else:
            z=np.sin(2*np.pi*(57*t+.46*(1-np.exp(-33*t))))*np.exp(-t*26)
        self.put(beat,z*vel*np.clip(t/.006,0,1)*np.clip((.16-t)/.023,0,1))

    def finish(self, name, rms_db):
        x=self.x.copy()
        # Wrapped echo renders the true loop tail, not a crossfade that erases the pickup.
        for gap, gain in [(711,.093),(1417,.052),(2198,.028)]:
            if self.loop:
                x += np.roll(self.x,gap)*gain
            else:
                x[gap:] += self.x[:-gap]*gain
        x-=x.mean()
        x=np.tanh(x / max(np.sqrt(np.mean(x*x)),1e-9)*10**(rms_db/20))
        if not self.loop:
            x*=np.minimum(np.arange(x.size)/(SR*.012),1)
            x*=np.minimum(np.arange(x.size-1,-1,-1)/(SR*.075),1)
        with wave.open(str(OUT / name),"wb") as f:
            f.setnchannels(1); f.setsampwidth(2); f.setframerate(SR)
            f.writeframes(np.rint(x*32767).astype("<i2").tobytes())

def suspense():
    # E minor shadows, modal altered second, deliberately sparse 3/4.
    s=Score(83,12,71)
    for i,(low,upper,steps) in enumerate([
        (40,59,[(.68,67),(1.62,66),(2.57,60)]),
        (41,57,[(.52,64),(2.06,62)]),
        (43,58,[(.74,70),(1.86,66),(2.54,67)]),
        (47,61,[(.51,65),(1.70,64),(2.51,63)])]):
        b=i*3
        s.tone(b-.15,2.8,low,"bow",.21)
        s.tone(b+.15,2.1,upper,"bow",.085)
        s.tone(b+.06,.37,low+12,"cello",.19)
        s.tone(b+2.18,.37,low+7,"cello",.14)
        for j,(p,n) in enumerate(steps): s.tone(b+p,.32,n,"celeste" if j!=1 else "reed",.13)
        s.hit(b+1.13,"wood",.036)
        if i%2==0:s.hit(b+2.74,"snare",.030)
    s.finish("suspense_noite.wav",-20)

def resgate():
    # Slow relief on a minor sixth, heard immediately; not a victory fanfare.
    s=Score(79,12,95)
    harmony=[
        (45,[57,60,66],[(.10,69,.64),(.87,67,.55),(1.64,64,.94)]),
        (43,[55,59,64],[(.04,62,.60),(.8,64,.47),(1.46,67,1.13)]),
        (41,[53,57,62],[(.05,65,.85),(1.23,62,.45),(1.86,60,.74)]),
        (40,[56,59,65],[(.09,59,.52),(.79,65,.49),(1.61,64,.94)])]
    for i,(low,chor,mel) in enumerate(harmony):
        b=i*3
        s.tone(b,1.73,low,"bow",.131)
        s.tone(b+1.58,.46,low+7,"cello",.14)
        for pos in [.23,1.26,2.17]:
            for j,n in enumerate(chor):
                s.tone(b+pos+j*.025,.52,n,"brush",.053 if pos!=2.17 else .037)
        for p,n,l in mel:s.tone(b+p,l,n,"reed",.227)
        if i%2==0:s.tone(b+2.59,.30,chor[1]+12,"celeste",.057)
        s.hit(b+2.66,"snare",.023)
    s.finish("resgate_noite.wav",-19)

def chase():
    # 126 BPM with offset pickups, midrange reed answers and sparse cup mute.
    s=Score(126,16,23)
    data=[
        (40,47,[64,67,71],[(.05,64,.33),(.58,67,.18),(1.46,66,.38),(2.13,62,.22),(3.27,65,.21)]),
        (41,48,[60,65,68],[(.04,65,.24),(.54,68,.29),(1.62,67,.20),(2.25,63,.37),(3.52,64,.13)]),
        (43,50,[62,67,70],[(.06,67,.24),(.55,70,.33),(1.57,66,.25),(2.22,70,.20),(3.12,69,.31)]),
        (47,42,[63,66,69],[(.02,71,.27),(.73,69,.30),(1.62,66,.20),(2.21,63,.23),(3.47,62,.25)])]
    for i,(low,alt,ch,mel) in enumerate(data):
        b=i*4
        for pos,n,v in [(0,low,.31),(.71,alt,.19),(1.41,low+12,.19),(2.06,low,.26),(2.72,low+12,.19),(3.45,alt,.21)]:
            s.tone(b+pos,.32,n,"cello",v)
        for j,(p,n,l) in enumerate(mel):
            s.tone(b+p,l,n,"reed",.234 if j%3==0 else .184)
        for j,p in enumerate([.41,1.87,3.01]):
            for k,n in enumerate(ch[1:]):
                s.tone(b+p+k*.009,.13,n,"cup",.139 if j==0 else .108)
        for p in [.59,1.7,2.54,3.62]:
            s.hit(b+p,"wood",.064 if p==1.7 else .046)
        s.hit(b,"kick",.083)
        s.hit(b+2.32,"snare",.065)
    s.finish("perseguicao_noite.wav",-17)

def escape():
    s=Score(120,1.36,619,loop=False)
    s.tone(.055,.23,64,"cup",.32)
    s.tone(.32,.19,60,"reed",.28)
    s.tone(.57,.35,57,"cup",.36)
    s.hit(.69,"wood",.10)
    s.finish("fuga_noite.wav",-19)

if __name__ == "__main__":
    OUT.mkdir(parents=True,exist_ok=True)
    suspense(); resgate(); chase(); escape()
