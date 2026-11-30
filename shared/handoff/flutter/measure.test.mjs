/* The Flutter measuring step against the sample app: its widget test writes the measured runs,
   and diff.mjs --measured on them flags the one planted mistake (the header title's weight)
   and nothing else; diff.mjs --flutter does the same in one command from the app's uhScreen.
   Skips where Flutter isn't installed (FLUTTER names another binary). */
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { spawnSync } from 'node:child_process';
import { mkdtempSync, readFileSync, rmSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';

const here = dirname(fileURLToPath(import.meta.url));
const app = join(here, 'fixtures', 'sample_app');
const flutter = process.env.FLUTTER || 'flutter';
const hasFlutter = spawnSync(flutter, ['--version'], { stdio: 'ignore' }).status === 0;

const run = (cmd, args, opts = {}) => {
  const r = spawnSync(cmd, args, { encoding: 'utf8', maxBuffer: 64 << 20, ...opts });
  return { ...r, all: `${r.stdout || ''}${r.stderr || ''}` };
};

test('the sample app, measured: diff.mjs flags the planted type drift and nothing else',
  { skip: !hasFlutter && 'Flutter is not installed', timeout: 10 * 60_000 }, (t) => {
    const out = mkdtempSync(join(tmpdir(), 'uh-measure-'));
    t.after(() => rmSync(out, { recursive: true, force: true }));

    const get = run(flutter, ['pub', 'get'], { cwd: app });
    assert.equal(get.status, 0, get.all);
    const measured = run(flutter, ['test', 'test/measure_test.dart'], { cwd: app, env: { ...process.env, UH_MEASURE_OUT: out } });
    assert.equal(measured.status, 0, measured.all);

    const r = run(process.execPath, [join(here, '..', 'diff.mjs'), '--spec', join(app, 'spec.json'), '--measured', out,
      '--tokens', join(here, '..', '..', 'theme', 'example.tokens.json'), '--json']);
    assert.equal(r.status, 1, r.all);
    const res = JSON.parse(r.stdout);
    assert.equal(res.runs, 6);
    assert.deepEqual(res.misses.map((m) => [m.kind, m.anchor, m.what]), [['token', 'lists.header.lists', 'type']]);
    assert.match(res.misses[0].build, /^20px\/700, line 28px, Fraunces$/);
    assert.equal(res.misses[0].at.length, 6);
    assert.deepEqual(res.warnings, []);

    // What the check rests on, run by run.
    for (const [preset, sticky] of [['small', true], ['small-landscape', false], ['large-landscape', false]]) {
      for (const scheme of ['', '.dark']) {
        const name = `lists.${preset}${scheme}`;
        const { anchors } = JSON.parse(readFileSync(join(out, `anchors-${name}.json`), 'utf8'));
        const { elements } = JSON.parse(readFileSync(join(out, `inspect-${name}.json`), 'utf8'));
        const one = (a) => anchors.find((x) => x.a === a);
        assert.equal(one('lists.header').sticky, sticky, `${name}: header pinned in the scroll view only in portrait`);
        assert.equal(one('lists.tabs').sticky, true, name);
        const rows = anchors.filter((x) => x.a === 'lists.your-lists.list.row');
        assert.equal(rows.length, 30, `${name}: every row of the lazy list, scrolled to`);
        assert.ok(rows.every((x, i) => i === 0 || x.box[1] > rows[i - 1].box[1]), `${name}: rows in place`);
        assert.equal(one('lists.your-lists.new-list').rendered, true, `${name}: the button below the list`);
        assert.deepEqual(anchors.map((x) => x.i), anchors.map((_, i) => i), name);
        assert.deepEqual([one('lists.tabs.nav.lists').text, one('lists.tabs.nav.settings').text], ['Lists', 'Settings'], name);
        assert.equal(one('lists.search.find').text, 'Search lists', name);
        assert.equal(one('lists.search.find').placeholder, 'Find a list', name);
        const title = elements.find((e) => e.uh === 'lists.header.lists');
        assert.deepEqual([title.family, title.lineHeight], ['Fraunces', 28], name);
        const texts = elements.map((e) => `${e.uh}|${e.text}|${e.box}`);
        assert.equal(new Set(texts).size, texts.length, `${name}: no text measured twice`);
      }
    }
  });

test('one command: diff.mjs --flutter runs the app\'s uhScreen through the measuring step and flags the planted drift',
  { skip: !hasFlutter && 'Flutter is not installed', timeout: 10 * 60_000 }, (t) => {
    const dir = mkdtempSync(join(tmpdir(), 'uh-check-'));
    t.after(() => rmSync(dir, { recursive: true, force: true }));
    /* A state the sample app's uhScreen has no widget for. */
    const spec = JSON.parse(readFileSync(join(app, 'spec.json'), 'utf8'));
    spec.screens[0].sections[3].members[1].when = { empty: { text: 'Make your first list' } };
    writeFileSync(join(dir, 'spec.json'), JSON.stringify(spec));
    const check = (...a) => run(process.execPath, [join(here, '..', 'diff.mjs'), '--spec', join(dir, 'spec.json'), '--flutter', app,
      '--tokens', join(here, '..', '..', 'theme', 'example.tokens.json'), ...a], { env: { ...process.env, FLUTTER: flutter } });

    const r = check('--json');
    assert.equal(r.status, 1, r.all);
    const res = JSON.parse(r.stdout);
    assert.equal(res.runs, 6, 'the default state at three presets, light and dark');
    assert.deepEqual(res.misses.map((m) => [m.kind, m.anchor, m.what, m.at.length]), [['token', 'lists.header.lists', 'type', 6]]);
    assert.deepEqual(res.unreachable, [{ screen: 'lists', state: 'empty', why: 'uhScreen gives no widget for it' }]);
    assert.deepEqual(res.warnings, []);

    const one = check('--screen', 'lists.your-lists', '--preset', 'small', '--scheme', 'dark');
    assert.equal(one.status, 0, one.all);
    assert.match(one.stdout, /^matches the spec, 1 warning \(1 run: 1 screen × 1 presets × 1 schemes\)$/m);
  });
