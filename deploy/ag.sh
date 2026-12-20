#!/usr/bin/env bash
# On the server (without root, on lean.mathematik.uni-freiburg.de beside the probability game, whose
# nginx serves the sites): the game Orders and Algebra at /ag/, with a bridge of its own (server/bridge.py as the
# user service ag-bridge, port 8095; the probability game's server/nginx.conf passes /ag/lean/ to it).
#   ~/lean/order-algebra-game/            this repository, branch main
#   ~/lean/sites/ag/               the built site
#   ~/lean/ag-allowed.txt, ~/lean/ag-contexts/   the contexts the bridge accepts, and elaborates ahead
#   ~/lean/ag-events.jsonl         what players do (server/stats.py)
# The journal (~/lean/journal, with all of Mathlib from the cache) and the REPL (~/lean/repl) are the
# probability game's; this game must have the same Lean version.
# Usage: ~/lean/order-algebra-game/deploy/ag.sh   (--start the first time; the first time of all, it clones
# the repository into ~/lean/order-algebra-game)
set -euo pipefail
L=$HOME/lean
export PATH=$HOME/bin:$HOME/.elan/bin:$PATH
N=$L/order-algebra-game
[ -d $N ] || git clone -q https://github.com/pfaffelh/order-algebra-game.git $N
# bash reads a script while it runs it: after the update, the rest is done by the new version
if [ -z "${AG_PULLED:-}" ]; then
  git -C $N fetch -q origin && git -C $N checkout -q -B main origin/main
  AG_PULLED=1 exec $N/deploy/ag.sh "$@"
fi
if [ "$(cat $N/lean-toolchain)" != "$(cat $L/repl/lean-toolchain)" ]; then
  echo "the game ($(cat $N/lean-toolchain)) and the REPL ($(cat $L/repl/lean-toolchain)) differ in their Lean version" >&2; exit 1
fi
mkdir -p $L/sites
(cd $N && lake build > $L/sites/build-ag.log 2>&1) || { grep -E '^error' $L/sites/build-ag.log | head -20; exit 1; }
rm -rf $N/_out/html-multi && (cd $N && lake exe orderalgebra > /dev/null)
rm -rf $L/sites/ag.new && cp -r $N/_out/html-multi $L/sites/ag.new && cp -r $N/OrderAlgebra/img $L/sites/ag.new/img
rm -rf $L/sites/ag.old && { [ -d $L/sites/ag ] && mv $L/sites/ag $L/sites/ag.old || true; } && mv $L/sites/ag.new $L/sites/ag && rm -rf $L/sites/ag.old
# (the sitemap of the whole site, with the pages of this game: the probability game's server/sitemap.py)
[ -f $L/probability-game/server/sitemap.py ] && python3 $L/probability-game/server/sitemap.py $L/sites || true
(cd $N && sha256sum Lean/*.lean) > $L/ag-allowed.txt
rm -rf $L/ag-contexts && mkdir -p $L/ag-contexts
for f in $N/Lean/*.lean; do cp "$f" "$L/ag-contexts/$(sha256sum "$f" | cut -c1-16).lean"; done

mkdir -p ~/.config/systemd/user && cp $N/deploy/ag-bridge.service ~/.config/systemd/user/
systemctl --user daemon-reload
stamp=$(cat $L/ag-allowed.txt $N/server/bridge.py $N/deploy/ag-bridge.service $L/repl/.lake/build/bin/repl | sha256sum)-$(git -C $L/journal rev-parse HEAD)
if [ "${1:-}" = --start ]; then
  systemctl --user enable ag-bridge && systemctl --user restart ag-bridge && echo "$stamp" > $L/ag-bridge.stamp
elif [ "$stamp" != "$(cat $L/ag-bridge.stamp 2>/dev/null)" ]; then
  systemctl --user restart ag-bridge && echo "$stamp" > $L/ag-bridge.stamp
else
  echo "bridge unchanged: not restarted"
fi
systemctl --user --no-pager status ag-bridge | grep -E '●|Active' || true
