"""What players do, per level: from the events the game sends (game.js, track) and the bridge appends
to EVENTS (server/bridge.py). On the server:

    python3 ~/lean/probability-game/server/stats.py ~/lean/events.jsonl [--since 2026-12-06] [--world Bernoulli] [--errors 3]

For each level of each world (in the order of the game):
  players   how many players opened it (a player: one visit of a world's page, as the id is made anew
            with each page)
  board     how many of them solved its board, solved  how many solved it all (with the proof)
  min       the time a player spent at it (median, minutes; counted while they tap or type)
  min✓      the same for those who solved it, until they solved it
  lines✗    the lines Lean did not take (median per player who wrote a line; and in all)
  wrong     wrong answers of a quiz or a table (in all), tips  taps on Tips (in all)
and with --errors n the n most frequent messages for lines Lean did not take.

With --lean4game: the play statistics as the server of lean4game keeps them (server/src/stats.ts there,
`ApiGameActivityStats`), so that the games can be compared: per 30-minute interval (UTC), language
of the game and first language of the browser (`pref`, recorded since 2026-12-16, `unknown` before)
  newSessions     players whose first check fell into the interval
  activeSessions  players with a check in the interval
  closedSessions  players whose session ended in it (5 minutes after their last event)
  checks          lines sent to Lean
  playSeconds     the gaps between two checks of a player, those of at most 20 minutes
A check is a line sent to Lean. There a session is a Lean process, which lives while the tab is open
and spans all levels of the game; here it is the random id of a page, so a player who plays two
worlds counts twice. As there, a player without a check is no session. Two more fields, of ours:
  visits          ids whose first event fell into the interval (also those who only played boards)
  activeSeconds   the time players tapped or typed (`time` events), boards included
Output as JSON (a list, as lean4game's /stats/games), or CSV with --csv.
"""
import argparse, csv, json, statistics, sys, time
from collections import Counter, defaultdict
from datetime import datetime, timezone

ORDER = ['Circuits', 'ENNReal', 'Discrete', 'Unit-Interval', 'Bernoulli', 'Binomial', 'Multi-Stage-Experiments', 'Hypergeometric']


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('file')
    ap.add_argument('--since', help='only events from this day on (YYYY-MM-DD)')
    ap.add_argument('--world', help='only this world (the last part of its address)')
    ap.add_argument('--errors', type=int, default=0, help='the most frequent messages of Lean per level')
    ap.add_argument('--lean4game', action='store_true', help='the play statistics as lean4game keeps them')
    ap.add_argument('--csv', action='store_true', help='with --lean4game: CSV instead of JSON')
    a = ap.parse_args()
    t0 = time.mktime(time.strptime(a.since, '%Y-%m-%d')) if a.since else 0
    if a.lean4game:
        return lean4game(a.file, t0, a.world, a.csv)

    # per (world, level): per player what they did
    lv = defaultdict(lambda: defaultdict(lambda: {'secs': 0, 'secs_solved': None, 'board': False, 'solved': False,
                                                  'bad': 0, 'lines': 0, 'wrong': 0, 'tips': 0, 'done_before': False}))
    msgs = defaultdict(Counter)
    players = set()
    for raw in open(a.file, encoding='utf-8'):
        try:
            e = json.loads(raw)
        except ValueError:
            continue
        if e.get('t', 0) < t0 or (a.world and e.get('world') != a.world):
            continue
        key = (e['world'], e['level'])
        p = lv[key][e['id']]
        players.add(e['id'])
        ev = e['ev']
        if ev == 'open' and e.get('done') and not (p['solved'] or p['lines'] or p['secs']):
            p['done_before'] = True  # (solved before the statistics began: no times for it)
        elif ev == 'time':
            p['secs'] += e.get('secs', 0)
        elif ev == 'board':
            p['board'] = True
        elif ev == 'solved':
            p['solved'] = True
            # (the time until solved: what was sent so far, and the part of the visit not yet sent,
            # unknown here; so the time of the visit in which it was solved counts in full)
            p['secs_solved'] = p['secs']
        elif ev == 'line':
            p['lines'] += 1
            if not e.get('ok'):
                p['bad'] += 1
                msgs[key][' '.join(e.get('msg', '').split())[:100]] += 1
        elif ev == 'wrong':
            p['wrong'] += 1
        elif ev == 'tips':
            p['tips'] += 1
    # the time of the visit in which a level was solved comes with the next `time` event: add it
    # (all the time at a level of a player who solved it, when it was solved in their last visit)
    for per in lv.values():
        for p in per.values():
            if p['solved'] and p['secs_solved'] is not None and p['secs_solved'] < p['secs']:
                p['secs_solved'] = p['secs']

    def med(xs):
        xs = [x for x in xs if x is not None]
        return statistics.median(xs) if xs else None

    def mins(s):
        return '—' if s is None else f'{s / 60:.1f}'

    print(f'{len(players)} players' + (f' since {a.since}' if a.since else ''))
    worlds = sorted({w for w, _ in lv}, key=lambda w: (ORDER.index(w) if w in ORDER else len(ORDER), w))
    for w in worlds:
        print(f'\n{w}')
        print(f"{'level':>5} {'players':>7} {'board':>6} {'solved':>6} {'min':>5} {'min✓':>5} {'lines✗':>9} {'wrong':>5} {'tips':>4}")
        for k in sorted(l for ww, l in lv if ww == w):
            per = {i: p for i, p in lv[(w, k)].items() if not p['done_before']}
            if not per:
                continue
            n = len(per)
            board = sum(p['board'] for p in per.values())
            solved = sum(p['solved'] for p in per.values())
            t = med([p['secs'] for p in per.values() if p['secs']])
            ts = med([p['secs_solved'] for p in per.values() if p['solved']])
            writers = [p['bad'] for p in per.values() if p['lines']]
            bad = med(writers)
            print(f"{k:>5} {n:>7} {board:>6} {solved:>6} {mins(t):>5} {mins(ts):>5} "
                  f"{'—' if bad is None else f'{bad:g}':>4} ({sum(writers):>3}) {sum(p['wrong'] for p in per.values()):>5} {sum(p['tips'] for p in per.values()):>4}")
            for m, c in msgs[(w, k)].most_common(a.errors):
                print(f'{"":>14}{c:>4}× {m}')


GAME = ('pfaffelh', 'order-algebra-game')  # (owner and repo, as lean4game names a game)
CLOSE = 5 * 60      # a session ends this long after its last event (lean4game stops an idle Lean process after 5 minutes)
BREAK = 20 * 60     # a longer gap between two checks is a break, not play time (lean4game's STATS_IDLE_MINUTES)
FIELDS = ['interval', 'owner', 'repo', 'language', 'preferredLanguage', 'newSessions', 'activeSessions',
          'closedSessions', 'checks', 'playSeconds', 'visits', 'activeSeconds']


def interval(t):
    """The start of the 30-minute interval of `t` (seconds), in UTC, e.g. `2026-10-22T14:30Z`."""
    d = datetime.fromtimestamp(t, timezone.utc)
    return d.replace(minute=0 if d.minute < 30 else 30, second=0, microsecond=0).strftime('%Y-%m-%dT%H:%MZ')


def lean4game(file, t0, world, as_csv):
    """The play statistics as lean4game keeps them, from the events (see the top of this file)."""
    per = defaultdict(list)
    for raw in open(file, encoding='utf-8'):
        try:
            e = json.loads(raw)
        except ValueError:
            continue
        if e.get('t', 0) >= t0 and (not world or e.get('world') == world) and 'id' in e:
            per[e['id']].append(e)
    rows = defaultdict(Counter)

    def add(e, t, **counts):
        rows[(interval(t), e.get('lang', 'unknown'), e.get('pref', 'unknown'))].update(counts)

    for evs in per.values():
        evs.sort(key=lambda e: e['t'])
        add(evs[0], evs[0]['t'], visits=1)
        for e in evs:
            if e['ev'] == 'time':
                add(e, e['t'], activeSeconds=e.get('secs', 0))
        checks = [e for e in evs if e['ev'] == 'line']
        if not checks:
            continue
        add(checks[0], checks[0]['t'], newSessions=1)
        seen, last = set(), None
        for e in checks:
            iv = interval(e['t'])
            if iv not in seen:
                seen.add(iv)
                add(e, e['t'], activeSessions=1)
            gap = e['t'] - last if last is not None else None
            add(e, e['t'], checks=1, playSeconds=gap if gap is not None and gap <= BREAK else 0)
            last = e['t']
        add(checks[-1], evs[-1]['t'] + CLOSE, closedSessions=1)

    out = [{'interval': iv, 'owner': GAME[0], 'repo': GAME[1], 'language': lang, 'preferredLanguage': pref,
            **{k: c.get(k, 0) for k in FIELDS[5:]}} for (iv, lang, pref), c in sorted(rows.items())]
    if as_csv:
        w = csv.DictWriter(sys.stdout, FIELDS)
        w.writeheader()
        w.writerows(out)
    else:
        json.dump(out, sys.stdout, indent=1)
        print()
    total = Counter()
    for r in out:
        total.update({k: r[k] for k in FIELDS[5:]})
    print(f"{len(out)} rows; in all: {total['newSessions']} sessions, {total['checks']} checks, "
          f"{total['playSeconds'] / 3600:.1f} h play time; {total['visits']} visits, "
          f"{total['activeSeconds'] / 3600:.1f} h active", file=sys.stderr)


if __name__ == '__main__':
    sys.exit(main())
