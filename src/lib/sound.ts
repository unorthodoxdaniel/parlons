/** Quiet synthesized cues; no audio downloads or third-party dependencies. */
export class SessionSound {
  private context: AudioContext | null = null;
  private voices = new Set<AudioScheduledSourceNode>();
  private clickBuffer: AudioBuffer | null = null;
  private clockBuffers: AudioBuffer[] | null = null;
  private clockBeat = 0;
  enabled = false;

  async enable(): Promise<boolean> {
    try {
      this.context ??= new AudioContext();
      await this.context.resume();
      this.enabled = this.context.state === 'running';
    } catch { this.enabled = false; }
    return this.enabled;
  }

  disable() {
    this.enabled = false;
    for (const voice of this.voices) {
      try { voice.stop(); } catch { /* Already ended. */ }
    }
    this.voices.clear();
  }

  play(cue: 'preparation' | 'finished' | 'tick' | 'reveal' | 'countdown' | 'rapidReveal', progress = 0) {
    const context = this.context;
    if (!this.enabled || !context || context.state !== 'running') return;
    try {
      if (cue === 'tick') {
        // A brief noise transient and a falling wooden tap stay distinct even
        // at the reel's fastest cadence, unlike overlapping sine-wave beeps.
        this.clickBuffer ??= context.createBuffer(1, Math.ceil(context.sampleRate * .012), context.sampleRate);
        const data = this.clickBuffer.getChannelData(0);
        for (let i = 0; i < data.length; i++) data[i] = Math.random() * 2 - 1;
        const start = context.currentTime;
        const weight = Math.min(1, Math.max(0, progress));
        const noise = context.createBufferSource();
        noise.buffer = this.clickBuffer;
        const filter = context.createBiquadFilter();
        filter.type = 'bandpass';
        filter.frequency.value = 2400 - 800 * weight;
        filter.Q.value = .8;
        const voice = context.createOscillator();
        voice.type = 'triangle';
        const pitch = (900 - 280 * weight) * (.96 + Math.random() * .08);
        voice.frequency.setValueAtTime(pitch, start);
        voice.frequency.exponentialRampToValueAtTime(pitch * .45, start + .012);
        const gain = context.createGain();
        gain.gain.setValueAtTime(.0001, start);
        gain.gain.linearRampToValueAtTime(.035 + .025 * weight, start + .001);
        gain.gain.exponentialRampToValueAtTime(.0001, start + .012);
        noise.connect(filter);
        filter.connect(gain);
        voice.connect(gain);
        gain.connect(context.destination);
        for (const source of [noise, voice]) {
          this.voices.add(source);
          source.onended = () => {
            this.voices.delete(source);
            source.disconnect();
            if (!this.voices.has(noise) && !this.voices.has(voice)) {
              filter.disconnect(); gain.disconnect();
            }
          };
          source.start(start);
          source.stop(start + .014);
        }
        return;
      }
      if (cue === 'countdown') {
        // A clock escapement makes two tiny mechanical impacts, rather than a
        // sustained electronic note. Cache a slightly higher tick and lower
        // tock, and alternate them at the timer's existing one-second cadence.
        this.clockBuffers ??= [0, 1].map(beat => {
          const buffer = context.createBuffer(1, Math.ceil(context.sampleRate * .028), context.sampleRate);
          const data = buffer.getChannelData(0);
          const pitch = beat === 0 ? 1850 : 1350;
          let seed = 97 + beat;
          for (let i = 0; i < data.length; i++) {
            const time = i / context.sampleRate;
            seed = (seed * 1664525 + 1013904223) >>> 0;
            const noise = seed / 4294967296 * 2 - 1;
            const impact = Math.sin(2 * Math.PI * pitch * time) * Math.exp(-time / .0015);
            const snap = noise * Math.exp(-time / .0008);
            const second = Math.max(0, time - .004);
            const catchClick = time < .004 ? 0 : Math.sin(2 * Math.PI * pitch * .7 * second) * Math.exp(-second / .0012);
            data[i] = .6 * impact + .25 * snap + .28 * catchClick;
          }
          return buffer;
        });
        const voice = context.createBufferSource();
        const gain = context.createGain();
        voice.buffer = this.clockBuffers[this.clockBeat++ % 2];
        gain.gain.value = .12;
        voice.connect(gain); gain.connect(context.destination);
        this.voices.add(voice);
        voice.onended = () => { this.voices.delete(voice); voice.disconnect(); gain.disconnect(); };
        voice.start();
        return;
      }
      // Keep the brief question-reveal note distinct from the mechanical clock.
      if (cue === 'rapidReveal') {
        const start = context.currentTime;
        const voice = context.createOscillator();
        const gain = context.createGain();
        voice.type = 'sine';
        voice.frequency.value = 740;
        const duration = .11;
        gain.gain.setValueAtTime(.0001, start);
        gain.gain.linearRampToValueAtTime(.035, start + .004);
        gain.gain.exponentialRampToValueAtTime(.0001, start + duration);
        voice.connect(gain); gain.connect(context.destination);
        this.voices.add(voice);
        voice.onended = () => { this.voices.delete(voice); voice.disconnect(); gain.disconnect(); };
        voice.start(start); voice.stop(start + duration + .01);
        return;
      }
      const notes = cue === 'finished' ? [660, 880] : cue === 'reveal' ? [520, 780] : [660];
      const duration = cue === 'reveal' ? .16 : .35;
      const volume = cue === 'reveal' ? .045 : .09;
      notes.forEach((frequency, index) => {
        const start = context.currentTime + index * (cue === 'reveal' ? .065 : .23);
        const voice = context.createOscillator();
        const gain = context.createGain();
        voice.type = 'sine';
        voice.frequency.value = frequency;
        gain.gain.setValueAtTime(0, start);
        gain.gain.linearRampToValueAtTime(volume, start + .005);
        gain.gain.exponentialRampToValueAtTime(.0001, start + duration);
        voice.connect(gain);
        gain.connect(context.destination);
        this.voices.add(voice);
        voice.onended = () => {
          this.voices.delete(voice);
          voice.disconnect(); gain.disconnect();
        };
        voice.start(start);
        voice.stop(start + duration + .03);
      });
    } catch { /* Audio failure must never interrupt the timer. */ }
  }
}
