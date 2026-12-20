"""Mirror of `cargo xtask i18n merge tr`: checks Turkish texts and writes `  tr:` lines.

usage: python merge.py <repo root> <scratch dir> [--write]
"""
import glob
import os
import re
import sys

LANG = "tr"


def decode(v):
    if v.startswith("'"):
        assert v.endswith("'")
        return v[1:-1].replace("''", "'")
    if not v.startswith('"'):
        return v
    assert v.endswith('"'), v
    inner = v[1:-1]
    o = []
    i = 0
    while i < len(inner):
        c = inner[i]
        if c != '\\':
            o.append(c)
            i += 1
            continue
        n = inner[i + 1]
        if n == 'n':
            o.append('\n'); i += 2
        elif n == 't':
            o.append('\t'); i += 2
        elif n in '\\"/':
            o.append(n); i += 2
        elif n == 'u':
            o.append(chr(int(inner[i + 2:i + 6], 16))); i += 6
        else:
            raise ValueError(v)
    return ''.join(o)


WORDS = {"y", "n", "yes", "no", "on", "off", "true", "false", "null", "~"}


def number_like(t):
    return bool(t) and t[0].isdigit() and all(
        c in "0123456789abcdefABCDEF" or c in "xXoOtT_.+-:" for c in t)


def is_float(t):
    try:
        float(t)
        return True
    except ValueError:
        return t.strip().lower() in ("inf", "-inf", "+inf", "nan", "infinity")


def encode(t):
    first = t[:1]
    plain = (first != '' and first.isalnum()
             and not t.endswith(' ') and not t.endswith(':')
             and ': ' not in t and ' #' not in t
             and not any(c in t for c in '"\'\\\n\t')
             and t.lower() not in WORDS and not is_float(t) and not number_like(t))
    if plain:
        return t
    out = ['"']
    for c in t:
        out.append({'"': '\\"', '\\': '\\\\', '\n': '\\n', '\t': '\\t'}.get(c, c))
    out.append('"')
    return ''.join(out)


def placeholders(t):
    return set(re.findall(r"%\{[^}]*\}", t))


def parse(lines):
    entries = []
    for i, line in enumerate(lines):
        if line.lstrip().startswith('#') or line.startswith('_version') or not line.strip():
            continue
        if line.startswith('  '):
            lang, val = line[2:].split(':', 1)
            e = entries[-1]
            e['langs'][lang] = decode(val.lstrip())
            e['at'][lang] = i
            e['end'] = i + 1
        elif line.endswith(':'):
            entries.append({'key': line[:-1], 'langs': {}, 'at': {}, 'end': i + 1})
        else:
            raise ValueError(f"line {i+1}: {line}")
    return entries


def problems(key, en, text):
    found = []
    if not text.strip() and en.strip():
        found.append("is empty")
    want, have = placeholders(en), placeholders(text)
    one_form = key.endswith("_one") or key.endswith("_one_trash")
    for n in sorted(want - have):
        found.append(f"lacks {n}")
    for n in sorted(have - want):
        if not (one_form and n == "%{count}"):
            found.append(f"has {n}, which the English text doesn't")
    if text.count('\n') != en.count('\n'):
        found.append("line breaks differ")
    if key.startswith("access."):
        if len(text) != 1:
            found.append(f"access key {text!r} is not one character")
        elif text != '-' and not text.isalnum():
            found.append(f"access key {text!r} not a letter")
    return found


def read_translations(scratch):
    tr = {}
    for path in sorted(glob.glob(os.path.join(scratch, "tr_*.txt"))):
        for n, line in enumerate(open(path, encoding="utf-8").read().split("\n"), 1):
            if not line or line.startswith("#"):
                continue
            key, sep, val = line.partition("|")
            if not sep:
                raise ValueError(f"{path}:{n}: no |")
            if val.startswith("«") and val.endswith("»"):
                val = val[1:-1]
            val = val.replace("⏎", "\n")
            if key in tr:
                raise ValueError(f"{path}:{n}: {key} twice")
            tr[key] = val
    return tr


def main():
    root, scratch = sys.argv[1], sys.argv[2]
    write = "--write" in sys.argv
    tr = read_translations(scratch)
    left = set(tr)
    bad, warn, missing = [], [], []
    plans = []
    for path in sorted(glob.glob(os.path.join(root, "crates", "*", "locales", "*.yml"))):
        raw = open(path, encoding="utf-8", newline="").read()
        eol = "\r\n" if "\r\n" in raw else "\n"
        lines = raw.split(eol)
        if lines and lines[-1] == "":
            lines.pop()
        entries = parse(lines)
        changed = False
        for e in reversed(entries):
            key = e['key']
            if key not in tr:
                if LANG not in e['langs']:
                    missing.append(f"{os.path.basename(path)}: {key}")
                continue
            left.discard(key)
            en = e['langs']['en']
            new = tr[key]
            p = problems(key, en, new)
            if p:
                bad.append(f"{key}: {'; '.join(p)}\n  en: {en!r}\n  tr: {new!r}")
                continue
            stop = lambda s: s.rstrip().endswith(('.', '。'))
            if stop(new) and not stop(en):
                warn.append(f"{key}: full stop\n  en: {en}\n  tr: {new}")
            line = f"  {LANG}: {encode(new)}"
            if LANG in e['at']:
                lines[e['at'][LANG]] = line
            else:
                lines.insert(e['end'], line)
            changed = True
        if changed:
            plans.append((path, eol.join(lines) + eol))
    for b in bad:
        print("BAD", b)
    for w in warn:
        print("WARN", w)
    print(f"{len(tr)} translations, {len(bad)} bad, {len(left)} unknown keys, {len(missing)} still missing")
    for k in sorted(left):
        print("UNKNOWN", k)
    if "--missing" in sys.argv:
        for m in missing:
            print("MISSING", m)
    if write:
        if bad or left:
            sys.exit("not written")
        for path, text in plans:
            with open(path, "w", encoding="utf-8", newline="") as f:
                f.write(text)
        print(f"written {len(plans)} files")


main()
