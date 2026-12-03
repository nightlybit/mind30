"""Report the answer-length cue per bank category: how often the correct option is the longest one.
Usage: python3 scripts/check_option_lengths.py [category ...]   Target: longest <= 35%, >1.3x longest wrong <= 5%."""
import json, glob, os, sys
ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "content", "bank")
bad = 0
for f in sorted(glob.glob(os.path.join(ROOT, "*.json"))):
    b = json.load(open(f))
    if "questions" not in b or (sys.argv[1:] and b["category"] not in sys.argv[1:]): continue
    n = lon = strong = 0
    for q in b["questions"]:
        if q.get("type") != "mcq": continue
        o = [len(x) for x in q["options"]]; c = o[q["answer"]]; w = max(v for i, v in enumerate(o) if i != q["answer"])
        n += 1; lon += c > w; strong += c > 1.3 * w
    if not n: continue
    ok = lon <= 0.35 * n and strong <= 0.05 * n; bad += not ok
    print(f"{'ok ' if ok else 'FIX'} {b['category']:24} {n:4} q  longest {100*lon//n:3}%  >1.3x {strong}")
sys.exit(1 if bad else 0)
