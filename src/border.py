# pick the two most different colors from the wal palette for window borders
import json, itertools, os
h = os.path.expanduser("~/.cache/wal")
c = json.load(open(h + "/colors.json"))["colors"]
cols = [c["color%d" % i].lstrip("#") for i in range(1, 7)]
rgb = lambda s: [int(s[i:i+2], 16) for i in (0, 2, 4)]
dist = lambda a, b: sum((x - y) ** 2 for x, y in zip(rgb(a), rgb(b)))
a, b = max(itertools.combinations(cols, 2), key=lambda p: dist(*p))
open(h + "/hypr-border.lua", "w").write(
    'return { active = {"rgba(%see)", "rgba(%see)"} }\n' % (a, b))
open(h + "/hypr-border.conf", "w").write(
    "$wp_border1 = rgba(%see)\n$wp_border2 = rgba(%see)\n" % (a, b))
