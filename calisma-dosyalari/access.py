"""Picks Turkish access keys that pass Arke's access_tests, and writes tr_access.txt.

The menus and labels are copied from crates/app/src/explorer/menu/access.rs (access_tests),
plus the rows that take a key outside those tests (with the menus they show in).
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(__file__))
here = os.path.dirname(os.path.abspath(__file__))
src = open(sys.argv[1], encoding="utf-8").read()

# Turkish texts
tr = {}
import glob
for path in glob.glob(os.path.join(here, "tr_*.txt")):
    if path.endswith("tr_access.txt"):
        continue
    for line in open(path, encoding="utf-8").read().split("\n"):
        if line and not line.startswith("#"):
            k, _, v = line.partition("|")
            if v.startswith("«") and v.endswith("»"):
                v = v[1:-1]
            tr[k] = v

block = src[src.index("const MENUS: &[(&str, &str)] = &["):src.index("/// The `access.*` key of each row")]
menus = {}
for m in re.finditer(r'\(\s*"([a-z_]+)",\s*"((?:[^"\\]|\\\n)*)",?\s*\)', block, re.S):
    menus[m.group(1)] = m.group(2).replace("\\\n", " ").split()
assert "folder" in menus and "recycle" in menus, menus.keys()

labels_src = src[src.index('const LABELS: &str = "') + len('const LABELS: &str = "'):]
labels_src = labels_src[:labels_src.index('";')]
labels = dict(p.split("=") for p in labels_src.replace("\\\n", " ").split())
BUTTONS = {"new_folder", "cut", "copy", "rename", "delete"}
SELECTION = ["folder", "folder_rm", "file_archive", "files_archives", "file_image", "file_json", "file_lnk"]

# More menus: the "⋯" additions, as the test makes them
for menu in list(menus):
    if menu.startswith("background") or menu in SELECTION:
        menus[menu + ", from ⋯"] = menus[menu] + ["sync", "compare"]

# Rows outside the test's table, with the rows they show with
extra_labels = {
    "open_split": "menu.open_in_split",
    "hide_place": "sidebar.hide_place",
    "select_all": "menu.select_all",
    "drop_recycle": "op.recycle",
    "drop_delete": "recycle.purge",
    "recycle_cut": "menu.cut",
    "restore_all": "recycle.restore_all",
    "empty_bin": "recycle.empty_bin",
    "reveal_linux": "menu.reveal_in_file_manager",
    "open_explorer_linux": "menu.open_in_file_manager",
}
extra_menus = {
    "x_side_recycle": ["open_tab", "fav_remove", "empty_bin", "restore_all", "open_explorer", "copy_path", "props"],
    "x_side_tree": menus["side_tree"] + ["hide_place"],
    "x_side_folder": menus["side_folder"] + ["hide_place", "new_window", "open_split"],
    "x_side_folder_rm": menus["side_folder_rm"] + ["hide_place", "new_window", "open_split"],
    "x_drop": ["drop_move", "drop_copy", "drop_shortcut", "drop_recycle", "drop_delete", "drop_cancel"],
    "x_recycle": ["restore", "recycle_cut", "open_from", "purge"],
    "x_text": ["copy", "select_all"],
}
all_labels = dict(labels)
all_labels.update(extra_labels)
all_menus = dict(menus)
all_menus.update(extra_menus)
# Linux: the rows naming the file manager take their own letters
linux = {}
for m, names in all_menus.items():
    if any(n in ("reveal", "open_explorer") for n in names):
        linux[m + " (linux)"] = [n + "_linux" if n in ("reveal", "open_explorer") else n for n in names]
all_menus.update(linux)

access_keys = [k[len("access."):] for k in tr.keys()] if False else None
en_access = re.findall(r"^access\.([a-z_]+):", open(sys.argv[2], encoding="utf-8").read(), re.M)


def label(name):
    key = all_labels.get(name)
    if key is None:
        return None
    t = tr[key]
    return re.sub(r"%\{(name|dest|op)\}", "", t)


def candidates(name):
    lab = label(name)
    if lab is None:
        raise SystemExit(f"no label for {name}")
    seen = {}
    words_start = {0} | {m.end() for m in re.finditer(r"[\s“”'\-/(]+", lab)}
    for i, c in enumerate(lab):
        if not c.isalpha():
            continue
        lc = c.lower()
        if len(lc) != 1 or lc in ("i", "ı"):
            continue
        if lc in seen:
            continue
        score = 10 if i == 0 else 6 if i in words_start else 2
        if not lc.isascii():
            score = 1
        seen[lc] = score
    scores[name] = seen
    return sorted(seen, key=lambda l: -seen[l])


scores = {}


names = sorted({n for ns in all_menus.values() for n in ns} | set(extra_labels))
missing = [n for n in en_access if n not in names]
# Access keys not in any menu here still get a letter of their label if they have one
neighbors = {n: set() for n in names}
for ns in all_menus.values():
    for a in ns:
        for b in ns:
            if a != b and (a in BUTTONS) == (b in BUTTONS):
                neighbors[a].add(b)
dom = {n: candidates(n) for n in names}
order = sorted(names, key=lambda n: (len(dom[n]) - len(neighbors[n]) * 0.2))
sol = {}
sys.setrecursionlimit(10000)


def pick():
    free = [n for n in names if n not in sol]
    if not free:
        return True
    # most constrained first
    def left(n):
        used = {sol[m] for m in neighbors[n] if m in sol}
        return [c for c in dom[n] if c not in used]
    n = min(free, key=lambda n: (len(left(n)), -len(neighbors[n])))
    for c in left(n):
        sol[n] = c
        if pick():
            return True
        del sol[n]
    return False


if not pick():
    raise SystemExit("no solution")


def free_for(n, c, ignore=()):
    return all(sol[m] != c for m in neighbors[n] if m not in ignore)


improved = True
while improved:
    improved = False
    for n in names:
        mine = sol[n]
        cur = scores[n][mine]
        for c in dom[n]:
            gain = scores[n][c] - cur
            if gain <= 0:
                break
            if free_for(n, c):
                sol[n] = c
                improved = True
                break
            users = [m for m in neighbors[n] if sol[m] == c]
            if len(users) == 1:
                m = users[0]
                old = sol[m]
                sol[n] = c
                alts = [d for d in dom[m] if d != old and free_for(m, d)]
                best = max(alts, key=lambda d: scores[m][d], default=None)
                if best is not None and gain - (scores[m][old] - scores[m][best]) > 0:
                    sol[m] = best
                    improved = True
                    break
                sol[n] = mine
        if improved:
            break


# Check, as access_tests does
for menu, ns in all_menus.items():
    seen = {}
    for n in ns:
        key = (sol[n], n in BUTTONS)
        assert key not in seen, f"{menu}: {seen.get(key)} and {n} share {sol[n]}"
        seen[key] = n
for n in names:
    assert sol[n] in label(n).lower(), n

for n in sorted(sol):
    print(f"{n:22} {sol[n].upper()}  {label(n)}")
print("not in any menu:", missing)
with open(os.path.join(here, "tr_access.txt"), "w", encoding="utf-8") as f:
    for n in en_access:
        f.write(f"access.{n}|{sol[n].upper()}\n")
