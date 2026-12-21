from pathlib import Path
import hashlib
import wave
import numpy as np

S = 16000
OUT = Path(__file__).resolve().parents[1] / 'assets/audio/ca_f07_audio_001'

class Score:
    def __init__(self, bpm, bars, seed):
        self.step = 60/bpm
        self.n = int(round(S * bars*4*self.step))
        self.y = np.zeros(self.n)
        self.rng = np.random.default_rng(seed)

    def event(self, beat, length, midi, voice, vel):
        presets = {
            'bass': (.011,.13, .17,[1,.29,.11,.05,.028]),
            'pizz': (.008,.16, .13,[1,.64,.28,.16,.075,.05]),
            'keys': (.011,.16,.15,[1,.31,.24,.1,.048]),
            'clar': (.037,.14,.39,[1,.05,.47,.041,.17,.018,.066]),
            'brass':(.022,.09,.49,[1,.68,.47,.29,.16,.087,.061,.025]),
            'flute':(.047,.14,.70,[1,.13,.035]),
            'vibes':(.012,.20,.43,[1,.12,.066,.012]),
        }
        attack,release,sustain,harms=presets[voice]
        hold=length*self.step
        t=np.arange(int(S*(hold+release))+1)/S
        a=np.clip(t/attack,0,1)
        a=a*a*(3-2*a)
        decay=sustain+(1-sustain)*np.exp(-t*(8 if voice in ['bass','pizz','brass','keys'] else 3.5))
        rel=np.clip((hold+release-t)/release,0,1)
        env=a*decay*rel*rel
        hz=440*2**((midi-69)/12)
        vib=(.020 if voice=='clar' else .016 if voice=='brass' else .008)*np.sin(2*np.pi*t*5.2)*(1-np.exp(-8*t))
        phase=2*np.pi*hz*t+vib
        x=np.zeros_like(t)
        for k,v in enumerate(harms,1):
            if k*hz<.43*S:
                bright=(.65+.35*np.exp(-t*12)) if k>2 else 1
                x+=v*np.sin(k*phase+(k-1)*.19)*bright
        x*=env*vel/sum(harms)
        self.add(x,beat)

    def drum(self,beat,voice,vel):
        t=np.arange(int(S*.18))/S
        noise=self.rng.normal(0,.55,len(t))
        if voice=='kick':
            x=np.sin(2*np.pi*(52*t+15*(1-np.exp(-38*t))/38))*np.exp(-24*t)
        elif voice=='wood':
            x=(np.sin(2*np.pi*790*t)*.8+np.sin(2*np.pi*1140*t)*.32+noise*.12)*np.exp(-71*t)
        elif voice=='brush':
            x=(noise*.84 + np.sin(2*np.pi*168*t)*.2)*np.exp(-25*t)
        else:
            x=(noise-np.roll(noise,1))*.57*np.exp(-49*t)
        x*=np.minimum(t/.004,1)*np.clip((.18-t)/.025,0,1)
        self.add(x*vel,beat)

    def add(self,x,beat):
        spot=int(round(S*self.step*beat))%self.n
        k=min(self.n-spot,len(x))
        self.y[spot:spot+k]+=x[:k]
        self.y[:len(x)-k]+=x[k:]

    def chord(self,beat,length,tones,voice,vel):
        for k,tone in enumerate(tones):
            self.event(beat+k*.013,length,tone,voice,vel)

    def save(self,filename,target_db):
        x=self.y
        # Simple periodic room taps keep tails continuous across the loop.
        x=x+np.roll(x,503)*.11+np.roll(x,1069)*.071+np.roll(x,1697)*.04
        x-=np.mean(x)
        rms=np.sqrt(np.mean(x*x))
        x=np.tanh(x*10**(target_db/20)/max(rms,1e-9))
        q=np.rint(x*32767).astype('<i2')
        with wave.open(str(OUT/filename),'wb') as f:
            f.setnchannels(1);f.setsampwidth(2);f.setframerate(S);f.writeframes(q.tobytes())

def suspense():
    s=Score(100,4,7)
    harmony=[(38,45,[62,65,69,76]),(43,50,[62,67,70,76]),(35,41,[59,62,65,74]),(45,40,[61,64,67,70])]
    phrases=[[(.48,74,.23),(1.72,77,.26),(2.72,76,.27),(3.47,69,.27)],[(.48,70,.3),(1.21,72,.21),(2.48,74,.28),(3.70,67,.16)],[(.73,77,.28),(1.76,74,.26),(2.71,71,.22),(3.5,65,.30)],[(.49,70,.22),(1.49,69,.25),(2.23,67,.2),(3.44,73,.24),(3.76,72,.14)]]
    for i,(root,fifth,chord) in enumerate(harmony):
        b=i*4
        for pos,note,vel in [(0,root,.29),(1.48,fifth,.16),(2.25,root,.21),(3.23,root+12,.13)]:
            s.event(b+pos,.29,note,'bass',vel)
        for p in [1.02,2.98]:
            s.drum(b+p,'wood',.095)
        for j,(p,n,length) in enumerate(phrases[i]):
            s.event(b+p,length,n,'pizz',.19-.015*j)
        for p in [.26,2.5]:
            s.chord(b+p,.28,chord[1:3],'vibes',.052)
        s.drum(b+2.18,'hat',.034)
    s.save('suspense.wav',-18)

def rescue():
    s=Score(110,4,13)
    motifs=[[(0,69,.76),(.94,72,.40),(1.48,67,.41),(2.17,65,.86),(3.4,69,.31)],
      [(0,71,.47),(.73,72,.76),(1.77,76,.35),(2.73,74,.31),(3.39,72,.38)],
      [(0,70,.73),(.93,74,.38),(1.48,72,.39),(2.05,67,.83),(3.27,69,.44)],
      [(0,72,.48),(.74,68,.47),(1.44,65,.66),(2.50,67,.35),(3.13,64,.43)]]
    chords=[(41,48,[53,60,62,69]),(45,52,[57,60,64,67]),(43,50,[55,58,62,65]),(48,43,[55,58,62,64])]
    for i,(root,alt,ch) in enumerate(chords):
        b=i*4
        for p,n,g in [(0,root,.26),(1.56,alt,.22),(2.55,root,.24),(3.23,alt,.14)]:
            s.event(b+p,.36,n,'bass',g)
        for p in [.54,1.49,2.57,3.54]:
            s.chord(b+p,.26,ch,'keys',.068 if p!=2.57 else .055)
        for j,(p,n,l) in enumerate(motifs[i]):
            s.event(b+p,l,n,'clar',.26 if j==0 else .22)
        if i in (1,3):
            for p,n in [(1.91,ch[-1]+12),(2.4,ch[-2]+12)]:
                s.event(b+p,.29,n,'flute',.073)
        s.drum(b+1.05,'brush',.083)
        s.drum(b+3.03,'wood',.05)
    s.save('resgate.wav',-17)

def chase():
    s=Score(148,8,25)
    harmonic=[(38,45,[65,69,71]),(43,50,[65,69,71]),(48,43,[64,70,74]),(41,48,[64,69,72]),(38,45,[65,69,74]),(45,40,[61,67,70]),(43,50,[62,64,70]),(45,40,[64,67,73])]
    line=[[(.49,74,.20),(1.26,77,.18),(2.05,71,.28),(3.0,69,.36),(3.58,77,.23)],
          [(0,79,.30),(.71,76,.21),(1.49,74,.24),(2.32,71,.24),(3.51,74,.21)],
          [(0,76,.32),(.56,79,.19),(1.23,82,.2),(2.05,77,.45),(3.28,76,.22)],
          [(0,81,.32),(.81,76,.31),(1.56,72,.24),(2.28,69,.19),(3.5,72,.23)],
          [(0,74,.29),(.74,77,.2),(1.28,81,.2),(2.05,74,.31),(2.81,71,.22),(3.4,69,.38)],
          [(0,73,.31),(1.09,76,.28),(1.73,82,.21),(2.35,76,.28),(3.60,73,.19)],
          [(0,74,.30),(.57,70,.22),(1.31,67,.22),(2.06,76,.33),(2.78,77,.19),(3.34,70,.25)],
          [(0,76,.27),(.65,73,.26),(1.3,69,.35),(2.04,67,.30),(2.76,73,.18),(3.59,72,.18)]]
    for i,(root,alt,ch) in enumerate(harmonic):
        b=i*4
        bass=[(0,root,.35),(.58,alt,.23),(1.50,root+12,.26),(2.03,root,.32),(2.76,alt,.22),(3.5,alt+1 if i%2 else root+2,.22)]
        if i==7:bass[-1]=(3.5,37,.21)
        for p,n,v in bass:s.event(b+p,.38,n,'bass',v)
        for j,(p,n,l) in enumerate(line[i]):
            s.event(b+p,l,n,'brass',.25 if j==0 else .215)
            if (i+j)%3==0:s.event(b+p+.028,l,n-12,'clar',.091)
        for j,p in enumerate([.52,1.77,2.54,3.34]):
            s.chord(b+p,.22,ch,'keys',.087 if j%2==0 else .062)
        s.drum(b,'kick',.15)
        s.drum(b+2.00,'kick',.10)
        for p in [1.04,3.03]: s.drum(b+p,'brush',.101)
        for p in [.31,.75,1.54,2.48,3.55]:s.drum(b+p,'hat',.058)
        if i%2==1:s.drum(b+3.75,'wood',.061)
    s.save('perseguicao.wav',-15.5)

if __name__=='__main__':
    OUT.mkdir(parents=True,exist_ok=True)
    suspense();rescue();chase()
    for p in sorted(OUT.glob('*.wav')):
        with wave.open(str(p),'rb') as f:
            n=f.getnframes()
            assert (f.getnchannels(),f.getsampwidth(),f.getframerate())==(1,2,S)
            x=np.frombuffer(f.readframes(n),'<i2').astype(float)/32768
        de=np.diff(x)
        seam=abs(x[-1]-x[0])
        peak=max(abs(x))
        rms=np.sqrt(np.mean(x*x))
        sp=np.abs(np.fft.rfft(x))**2
        f=np.fft.rfftfreq(n,1/S)
        assert peak<.98 and seam<max(.040,np.quantile(abs(de),.95)),(p,peak,seam)
        print(p.name, f"{n/S:.4f}s  {p.stat().st_size} bytes  RMS {20*np.log10(rms):.2f}dBFS  Peak {20*np.log10(peak):.2f}dBFS  seam {seam:.5f}  centroid {sum(f*sp)/sum(sp):.1f}Hz  sha256 {hashlib.sha256(p.read_bytes()).hexdigest()}")
