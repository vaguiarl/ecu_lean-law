#!/usr/bin/env python3
"""
Ingest all 11 published months of INEC ENEMDU 2026 (Q1, Q2, Jul-Nov 2026)
and produce clean micro-extracts + summary diagnostics for all Lean-implied
RD, bunching, and difference-in-discontinuities tests.
"""
import csv
import glob
import os
import collections
import math

DATA_DIR = "/Users/victoraguiar/.gemini/antigravity/scratch/ecuador-labor-law-lean/empirical/data"
OUT_DIR = "/Users/victoraguiar/.gemini/antigravity/scratch/ecuador-labor-law-lean/empirical/processed"
os.makedirs(OUT_DIR, exist_ok=True)

CSV_FILES = sorted(glob.glob(os.path.join(DATA_DIR, "enemdu_persona_2026*.csv")))
print(f"Found {len(CSV_FILES)} ENEMDU 2026 persona CSV files:")
for f in CSV_FILES:
    print(" ", os.path.basename(f))

def to_float(s):
    if s is None:
        return None
    s = s.strip().replace(",", ".")
    if s == "":
        return None
    try:
        return float(s)
    except ValueError:
        return None

def to_int(s):
    if s is None:
        return None
    s = s.strip()
    if s == "":
        return None
    try:
        return int(float(s.replace(",", ".")))
    except ValueError:
        return None

def clean_income(v):
    if v is None or v >= 999999 or v < 0:
        return None
    return v

# Output CSVs for R econometric analysis:
# 1. salaried_2026.csv: all salaried workers (p42 in {1,2,3,4,10}, empleo==1)
# 2. unemployed_2026.csv: all unemployed workers (desempleo==1)
# 3. all_employed_2026.csv: compact table of all employed (for overall shares / est size)

sal_cols = [
    "periodo", "area", "estrato", "upm", "fexp", "p02", "p03", "nnivins",
    "p42", "p43", "group_sector", "formal_iess", "p44d", "p44f", "p44h", "p44j", "p44k",
    "p45", "p47a", "p47b", "p49", "p51a", "p24", "p26", "p61b1", "secemp", "rama1",
    "p66", "p67", "w_gross", "ingrl", "hourly_gross", "hourly_net"
]
unemp_cols = [
    "periodo", "area", "estrato", "upm", "fexp", "p02", "p03", "nnivins",
    "condact", "p32", "p33", "p37", "p38", "p39", "p42", "p61b1", "p05a"
]

period_counts = collections.Counter()
seen_keys = set()
dup_count = 0
total_rows = 0
emp_rows = 0
sal_rows = 0
unemp_rows = 0

# Quick counters for immediate verification
daycare_by_size = collections.defaultdict(lambda: [0, 0, 0.0, 0.0])  # [yes, total, w_yes, w_tot]
hours_by_group = collections.defaultdict(lambda: [0, 0, 0, 0.0, 0.0, 0.0]) # [n, >40, 41-52, w_n, w_>40, w_41-52]

sal_path = os.path.join(OUT_DIR, "enemdu_2026_salaried.csv")
unemp_path = os.path.join(OUT_DIR, "enemdu_2026_unemployed.csv")

with open(sal_path, "w", newline="", encoding="utf-8") as f_sal, \
     open(unemp_path, "w", newline="", encoding="utf-8") as f_unemp:
    w_sal = csv.writer(f_sal)
    w_unemp = csv.writer(f_unemp)
    w_sal.writerow(sal_cols)
    w_unemp.writerow(unemp_cols)

    for path in CSV_FILES:
        with open(path, encoding="utf-8-sig") as f:
            reader = csv.DictReader(f, delimiter=";")
            for row in reader:
                total_rows += 1
                per = row.get("periodo", "").strip()
                idp = row.get("id_persona", "").strip()
                key = (per, idp)
                if idp and key in seen_keys:
                    dup_count += 1
                    continue
                if idp:
                    seen_keys.add(key)
                period_counts[per] += 1

                fexp = to_float(row.get("fexp"))
                if fexp is None or fexp <= 0:
                    continue

                emp = row.get("empleo", "").strip()
                desemp = row.get("desempleo", "").strip()
                p42 = to_int(row.get("p42"))

                if emp == "1":
                    emp_rows += 1
                    if p42 in (1, 2, 3, 4, 10):
                        sal_rows += 1
                        p44f = to_int(row.get("p44f"))
                        p44h = to_int(row.get("p44h"))
                        p44d = to_int(row.get("p44d"))
                        p44j = to_int(row.get("p44j"))
                        p44k = to_int(row.get("p44k"))
                        p43 = to_int(row.get("p43"))
                        p45 = to_int(row.get("p45"))
                        p47a = to_int(row.get("p47a"))
                        p47b = to_int(row.get("p47b"))
                        p49 = to_int(row.get("p49"))
                        p51a = to_int(row.get("p51a"))
                        p24 = to_int(row.get("p24"))
                        p26 = to_int(row.get("p26"))
                        p61b1 = to_int(row.get("p61b1"))
                        secemp = to_int(row.get("secemp"))
                        rama1 = to_int(row.get("rama1"))

                        p66 = clean_income(to_float(row.get("p66")))
                        p67 = clean_income(to_float(row.get("p67")))
                        ingrl = clean_income(to_float(row.get("ingrl")))

                        if p66 is not None:
                            w_gross = p66 + (p67 if p67 is not None else 0.0)
                        else:
                            w_gross = None

                        formal_iess = 1 if (p44f == 1 or p61b1 in (1, 4)) else 0
                        # Clean institutional group for causal comparisons:
                        # 1 = Public (p42==1)
                        # 2 = Private Formal (p42==2 & p44f==1)
                        # 3 = Private Informal (p42==2 & p44f==2)
                        # 4 = Other Salaried (jornalero/tercerizado/domestico)
                        if p42 == 1:
                            grp = "Public"
                        elif p42 == 2 and p44f == 1:
                            grp = "Private_Formal"
                        elif p42 == 2 and p44f == 2:
                            grp = "Private_Informal"
                        else:
                            grp = "Other_Salaried"

                        hr_gross = (w_gross / (4.333333 * p51a)) if (w_gross is not None and p51a and p51a > 0) else None
                        hr_net = (p66 / (4.333333 * p51a)) if (p66 is not None and p51a and p51a > 0) else None

                        w_sal.writerow([
                            per, row.get("area","").strip(), row.get("estrato","").strip(),
                            row.get("upm","").strip(), f"{fexp:.4f}",
                            row.get("p02","").strip(), row.get("p03","").strip(), row.get("nnivins","").strip(),
                            p42, "" if p43 is None else p43, grp, formal_iess,
                            "" if p44d is None else p44d, "" if p44f is None else p44f,
                            "" if p44h is None else p44h, "" if p44j is None else p44j,
                            "" if p44k is None else p44k,
                            "" if p45 is None else p45, "" if p47a is None else p47a,
                            "" if p47b is None else p47b, "" if p49 is None else p49,
                            "" if p51a is None else p51a, "" if p24 is None else p24,
                            "" if p26 is None else p26, "" if p61b1 is None else p61b1,
                            "" if secemp is None else secemp, "" if rama1 is None else rama1,
                            "" if p66 is None else f"{p66:.2f}",
                            "" if p67 is None else f"{p67:.2f}",
                            "" if w_gross is None else f"{w_gross:.2f}",
                            "" if ingrl is None else f"{ingrl:.2f}",
                            "" if hr_gross is None else f"{hr_gross:.4f}",
                            "" if hr_net is None else f"{hr_net:.4f}"
                        ])

                        # Daycare Art 155 compliance by firm size (Private Formal)
                        if grp == "Private_Formal" and p44h in (1, 2):
                            if p47a == 2:
                                sz = "100+"
                            elif p47b is not None and p47b >= 50:
                                sz = "50-99"
                            elif p47b is not None and p47b >= 25:
                                sz = "25-49"
                            elif p47b is not None:
                                sz = "1-24"
                            else:
                                sz = "NA"
                            d = daycare_by_size[sz]
                            d[1] += 1
                            d[3] += fexp
                            if p44h == 1:
                                d[0] += 1
                                d[2] += fexp

                        # Hours summary
                        if p51a is not None and p51a > 0:
                            h = hours_by_group[grp]
                            h[0] += 1; h[3] += fexp
                            if p51a > 40:
                                h[1] += 1; h[4] += fexp
                            if 41 <= p51a <= 52:
                                h[2] += 1; h[5] += fexp

                if desemp == "1":
                    unemp_rows += 1
                    w_unemp.writerow([
                        per, row.get("area","").strip(), row.get("estrato","").strip(),
                        row.get("upm","").strip(), f"{fexp:.4f}",
                        row.get("p02","").strip(), row.get("p03","").strip(), row.get("nnivins","").strip(),
                        row.get("condact","").strip(), row.get("p32","").strip(),
                        row.get("p33","").strip(), row.get("p37","").strip(),
                        row.get("p38","").strip(), row.get("p39","").strip(),
                        "" if p42 is None else p42, row.get("p61b1","").strip(),
                        row.get("p05a","").strip()
                    ])

print(f"\nTotal rows read: {total_rows:,} | Duplicates skipped: {dup_count:,}")
print("Periods covered (unique person-month obs):")
for per, cnt in sorted(period_counts.items()):
    print(f"  {per}: {cnt:,}")
print(f"\nEmployed rows: {emp_rows:,} | Salaried rows: {sal_rows:,} | Unemployed rows: {unemp_rows:,}")

print("\n=== Art. 155 Daycare Compliance (Private Formal, p44h==1) by Establishment Size ===")
for sz in ["1-24", "25-49", "50-99", "100+", "NA"]:
    d = daycare_by_size[sz]
    pct_raw = (100 * d[0] / d[1]) if d[1] else 0
    pct_w = (100 * d[2] / d[3]) if d[3] else 0
    print(f"  Size {sz:6s}: {d[0]:4d} / {d[1]:6d} ({pct_raw:.3f}% raw | {pct_w:.3f}% weighted)")

print("\n=== Weekly Habitual Hours (p51a) by Sector Group (Jan-Nov 2026) ===")
for grp in ["Private_Formal", "Public", "Private_Informal", "Other_Salaried"]:
    h = hours_by_group[grp]
    if h[0]:
        print(f"  {grp:18s}: N={h[0]:6d} | >40h: {100*h[1]/h[0]:.2f}% raw ({100*h[4]/h[3]:.2f}% wtd) | 41-52h: {100*h[2]/h[0]:.2f}% raw ({100*h[5]/h[3]:.2f}% wtd)")
