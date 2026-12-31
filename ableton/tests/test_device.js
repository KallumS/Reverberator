/* The Max for Live device, run in Node on a pretend Max and a pretend Live.
 *   python3 ableton/kit/build.py ableton/device.json && node --test ableton/tests/ */
'use strict';
const test = require('node:test');
const assert = require('node:assert');
const fs = require('node:fs');
const path = require('node:path');
const suite = require('../kit/test/audio_suite.js');
const { compare } = require('../kit/test/gen_compare.js');
const genexpr = require('../kit/test/genexpr.js');
const J = require('../kit/runtime/jsfx.js');
require('../kit/test/palette_suite.js')();

const ROOT = path.join(__dirname, '..', '..');
const JSFX = path.join(ROOT, 'Reverberator.jsfx');
const { device, code } = suite({ bundle: path.join(__dirname, '..', 'Reverberator.js'), maxpat: path.join(__dirname, '..', 'Reverberator.maxpat'),
        jsfx: JSFX, name: 'Reverberator', window: [760, 480], memory: 524288 });

test('every material sounds in gen~ as it does in the runtime', () => {
  const text = fs.readFileSync(JSFX, 'utf8');
  const input = (i, c) => (i % 7000 < 3 ? 0.7 : 0) + 0.03 * Math.sin(i * 0.013 * (c + 1));
  for (let m = 0; m < 20; m++) {
    const r = compare(text, { seconds: 0.25, input, sliders: { 1: m, 2: 70 }, memory: 524288 });
    assert.ok(r.worst < 1e-6, 'material ' + m + ': worst ' + r.worst + ' at ' + r.at);
  }
});

// ---- controls moved while it sounds (docs/adr/0020), on the gen~ code in the device ----
const SR = 48000;
// moves: [[sample, slider, value]]; returns both sides
function play(seconds, input, sliders, moves) {
  const g = genexpr.load(code, { sampleRate: SR }), n = Math.round(seconds * SR);
  const L = new Float64Array(n), R = new Float64Array(n);
  Object.keys(sliders).forEach((k) => g.set('slider' + k, sliders[k]));
  for (let i = 0, k = 0; i < n; i++) {
    while (moves && k < moves.length && moves[k][0] <= i) { g.set('slider' + moves[k][1], moves[k][2]); k++; }
    const x = input(i), y = g.step(x, x);
    L[i] = y[0]; R[i] = y[1];
  }
  return { L, R };
}
const energy = (a, from, to) => { let e = 0; for (let i = from; i < to; i++) e += a[i] * a[i]; return e; };
const HANDPAN = 13, CLING = 16, FOIL = 15, PIPE = 4, GLASS = 5;

test('a material sounds the same after another as it does fresh', () => {
  const HIT = SR, SWITCH = 24064, hit = (i) => (i === HIT ? 0.5 : 0);
  // driven hard, and quiet again when the switch comes, so only the engines could remember
  const driven = (i) => hit(i) + (i < 18000 ? 0.8 * Math.sin(2 * Math.PI * 100 * i / SR) * Math.min(1, (18000 - i) / 2400) : 0);
  const fresh = play(1.6, hit, { 1: HANDPAN, 2: 100, 8: 0 }).L;
  const after = play(1.6, driven, { 1: CLING, 2: 100, 8: 100 }, [[SWITCH, 1, HANDPAN], [SWITCH, 8, 0]]).L;
  const left = after.map((v, i) => v - fresh[i]);
  const db = 10 * Math.log10(energy(left, HIT, left.length) / energy(fresh, HIT, fresh.length));
  assert.ok(db < -40, 'what differs is ' + db.toFixed(1) + ' dB from the ring');
});

test('Decay above 100% lasts longer, and leaves the pipes in tune', () => {
  const hit = (i) => (i === 100 ? 0.5 : 0);
  // how much of the ring is left from 0.4 s
  const late = (decay) => { const y = play(0.9, hit, { 1: FOIL, 2: 100, 8: 0, 4: decay }).L; return 10 * Math.log10(energy(y, 19200, 43200) / energy(y, 0, 43200)); };
  const usual = late(100), longer = late(400);
  assert.ok(longer > usual + 20, 'foil after 0.4 s: ' + usual.toFixed(1) + ' dB at 100%, ' + longer.toFixed(1) + ' dB at 400%');
  const y = play(2, hit, { 1: PIPE, 2: 100, 8: 0, 4: 400 });
  // each side also hears a quarter of the other: take it out
  const own = y.L.map((v, i) => v - 0.25 * y.R[i]);
  let best = 0, at = 0;
  for (let f = 90; f < 140; f += 0.25) {
    let re = 0, im = 0;
    for (let i = 4800; i < own.length; i++) { const w = Math.sin(Math.PI * (i - 4800) / (own.length - 4800)) ** 2, p = 2 * Math.PI * f * i / SR; re += w * own[i] * Math.cos(p); im += w * own[i] * Math.sin(p); }
    if (re * re + im * im > best) { best = re * re + im * im; at = f; }
  }
  assert.ok(Math.abs(at - 111.36) < 1.5, 'the left pipe plays ' + at + ' Hz, not 111.4');
});

test('the smooth controls do not click', () => {
  // a click is highs that were not there: the fourth difference of a low tone is nearly nothing
  const AT = 36137, tone = (i) => 0.25 * Math.sin(2 * Math.PI * 330 * i / SR) * Math.min(1, i / 4800);
  const highs = (y, from, to) => { let m = 0; for (let i = from; i < to; i++) m = Math.max(m, Math.abs(y[i] - 4 * y[i - 1] + 6 * y[i - 2] - 4 * y[i - 3] + y[i - 4])); return m / 16; };
  [[4, 100, 400], [5, -50, 50], [7, 0, 103], [8, 0, 60], [10, 20, 300], [11, 20000, 2000]].forEach(([k, from, to]) => {
    const y = play(0.85, tone, { 1: GLASS, 2: 100, 8: 0, [k]: from }, [[AT, k, to]]).L;
    let peak = 0;
    for (let i = AT - 4800; i < y.length; i++) peak = Math.max(peak, Math.abs(y[i]));
    const db = 20 * Math.log10(highs(y, AT - 10, y.length) / peak + 1e-9);
    assert.ok(db < -70, 'slider' + k + ' moved: highs at ' + db.toFixed(1) + ' dB');
  });
});

test('controls moved while it sounds do in gen~ what they do in the runtime', () => {
  const text = fs.readFileSync(JSFX, 'utf8'), B = 32, realRandom = Math.random;
  // the same sequence of random numbers gen_compare.js gives the runtime, as gen~'s
  let s = 22222;
  Math.random = () => { s = s * 16807 - 2147483647 * Math.floor(s * 16807 / 2147483647); return s / 2147483647; };
  try {
    const fx = new J.JSFX(text, { sampleRate: SR }), g = genexpr.load(code, { sampleRate: SR });
    const both = (k, v) => { fx.setSlider(k, v); g.set('slider' + k, v); };
    both(1, CLING); both(2, 70); both(8, 80);
    fx.init(SR);
    const moves = { 150: [4, 250], 220: [11, 3000], 290: [7, 40], 360: [1, HANDPAN], 430: [10, 200], 500: [5, 30], 570: [8, 20], 640: [3, 150] };
    const ins = [new Float32Array(B), new Float32Array(B)], outs = [new Float32Array(B), new Float32Array(B)];
    let worst = 0, at = -1;
    for (let b = 0; b < 750; b++) {
      if (moves[b]) both(moves[b][0], moves[b][1]);
      for (let i = 0; i < B; i++) { const n = b * B + i; ins[0][i] = ins[1][i] = (n % 7000 < 3 ? 0.7 : 0) + 0.05 * Math.sin(n * 0.02); }
      fx.process(B, ins, outs, []);
      for (let i = 0; i < B; i++) { const y = g.step(ins[0][i], ins[1][i]); for (let c = 0; c < 2; c++) { const d = Math.abs(y[c] - outs[c][i]); if (!(d <= worst)) { worst = d; at = b * B + i; } } }
    }
    assert.ok(worst < 1e-6, 'worst ' + worst + ' at sample ' + at);
  } finally { Math.random = realRandom; }
});

test("the window keeps to Live's colours: no Options button, and nothing it draws is missing here", () => {
  const said = [], log = console.log, err = console.error;
  console.log = console.error = (...a) => said.push(a.join(' '));
  try {
    const d = device();
    d.run(100); d.paint();
    assert.strictEqual(d.ctx.fx.getVar('kt_host'), 1);
    assert.ok(d.texts().includes('REVERBERATOR'), 'the window drew its title');
    assert.ok(!d.texts().some((t) => /^(Options|Theme|Fades)$/.test(t)), 'no Options');
    d.ctx.onclick(250, 25, 1, 0, 0, 0, 0, 0); d.paint(); d.ctx.ondrag(250, 25, 0); d.paint();   // where it is in REAPER
    assert.ok(!d.ctx.D.menu, 'no menu there');
  } finally { console.log = log; console.error = err; }
  assert.deepStrictEqual(said.filter((s) => /JSFX: no/.test(s)), []);
});
