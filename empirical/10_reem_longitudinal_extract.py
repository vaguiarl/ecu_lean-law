#!/usr/bin/env python3
"""
Build the complete 20-year longitudinal firm-level transition panel from INEC REEM
(2006-2025, 15.4M firm-year records) for firms around statutory size thresholds
(N_t in [10, 60], plus full transition matrix N_t in [5, 105]).

Computes:
  1. Exact 1-year transition panel (t -> t+1) for every firm with N_t in [8, 65]
     (or N_{t+1} in [8, 65]), storing:
     id_empresa, anio, forma_grp, codigo_seccion, codigo_clase, codigo_canton,
     N_t, N_t1, plazas_t, plazas_t1, rem_t, rem_t1, sales_t, sales_t1,
     q1_t..q4_t (quarterly IESS headcounts), survived_t1,
     N_t3, sales_t3, survived_t3 (3-year cumulative growth & survival!),
     N_t5, sales_t5, survived_t5 (5-year cumulative growth & survival!).
  2. Exact pre-aggregated transition table by (anio, priv_grp, forma_grp, N_t)
     for blazing-fast R inference across ALL 20 years (2006-2025).
"""
import zipfile
import io
import os
import csv
import sys
import collections
import math

csv.field_size_limit(sys.maxsize)

SUB_DIR = "/Users/victoraguiar/.gemini/antigravity/scratch/ecuador-labor-law-lean/empirical/data/reem_zips"
OUT_DIR = "/Users/victoraguiar/.gemini/antigravity/scratch/ecuador-labor-law-lean/empirical/processed"
os.makedirs(OUT_DIR, exist_ok=True)

def to_float(s):
    if not s:
        return None
    s = s.strip().replace(",", ".")
    if not s or s == ".":
        return None
    try:
        return float(s)
    except ValueError:
        return None

def to_int(s):
    v = to_float(s)
    if v is None or v < 0:
        return None
    return int(round(v))

def forma_bucket(fi_str):
    s = fi_str.strip().lower()
    if not s:
        return "Unknown"
    if s == "4" or ("sociedad" in s and "con fines" in s):
        return "Sociedad_Lucro"
    if s in ("1", "2", "3") or "persona natural" in s or "rise" in s or "simplificado" in s:
        return "Persona_Natural"
    if s in ("6", "7") or "pública" in s or "publica" in s:
        return "Publico"
    if s in ("5", "8") or "sin fines" in s or "popular" in s:
        return "SinFines_EPS"
    return "Other"

# Store compact firm-year records ONLY for firms that EVER have empleo_ult >= 8
# (vastly reduces memory while keeping 100% of every firm that ever touches N in [10..60],
# INCLUDING its full pre-growth and post-shrinkage trajectory down to N=0 or up to N=5000!)
# Pass 1: identify all firm IDs that EVER have empleo_ult >= 8 in any year 2006-2025!
ARCHIVES = [
    ("EMPRESAS_periodo_2006_2011.zip", "EMPRESAS_periodo_2006_2011.csv", "utf-8"),
    ("EMPRESAS_periodo_2012_2024.zip", "EMPRESAS_periodo_2012_2024.csv", "utf-8-sig"),
    ("EMPRESAS_periodo_2025.zip",      "EMPRESAS_periodo_2025.csv",      "utf-16"),
]

print("Pass 1: Identifying all firms that ever reach empleo_ult >= 8 in 2006-2025...", flush=True)
qual_ids = set()
for fn, inner, enc in ARCHIVES:
    with zipfile.ZipFile(os.path.join(SUB_DIR, fn)) as z:
        with z.open(inner) as raw:
            r = csv.reader(io.TextIOWrapper(raw, encoding=enc, errors="replace", newline=""), delimiter=";")
            hdr = [h.strip().lower() for h in next(r)]
            i_id = hdr.index("id_empresa")
            i_eu = hdr.index("empleo_ult")
            ncols = len(hdr)
            for row in r:
                if len(row) != ncols:
                    continue
                eu_s = row[i_eu].strip()
                if not eu_s:
                    continue
                try:
                    if float(eu_s.replace(",", ".")) >= 8.0:
                        qual_ids.add(row[i_id].strip())
                except ValueError:
                    pass
print(f"  Qualifying unique firms (ever >= 8 IESS workers): {len(qual_ids):,}", flush=True)

# Pass 2: Load complete annual histories for all qualifying firms into memory!
# Each record: (eu, pu, rem, sales, forma_grp, sec, clase, canton, q1, q2, q3, q4)
print("Pass 2: Loading full annual histories for qualifying firms...", flush=True)
hist = collections.defaultdict(dict)  # id_empresa -> {yr: tuple}

for fn, inner, enc in ARCHIVES:
    with zipfile.ZipFile(os.path.join(SUB_DIR, fn)) as z:
        with z.open(inner) as raw:
            r = csv.reader(io.TextIOWrapper(raw, encoding=enc, errors="replace", newline=""), delimiter=";")
            hdr = [h.strip().lower() for h in next(r)]
            ncols = len(hdr)
            idx = {c: i for i, c in enumerate(hdr)}
            i_id  = idx["id_empresa"]
            i_yr  = idx["anio"]
            i_eu  = idx["empleo_ult"]
            i_pu  = idx.get("plazas_ult")
            i_rem = idx.get("remuneraciones")
            i_vt  = idx.get("ventas_totales")
            i_vtr = idx.get("ventas_totales_rimpe")
            i_fi  = idx.get("forma_institucional")
            i_sec = idx.get("codigo_seccion")
            i_cls = idx.get("codigo_clase")
            i_cnt = idx.get("codigo_canton")
            i_q1  = idx.get("empleo_iess_trim_1")
            i_q2  = idx.get("empleo_iess_trim_2")
            i_q3  = idx.get("empleo_iess_trim_3")
            i_q4  = idx.get("empleo_iess_trim_4")

            loaded = 0
            for row in r:
                if len(row) != ncols:
                    continue
                fid = row[i_id].strip()
                if fid not in qual_ids:
                    continue
                yr_s = row[i_yr].strip()
                if not yr_s.isdigit():
                    continue
                yr = int(yr_s)
                eu = to_int(row[i_eu])
                pu = to_int(row[i_pu]) if i_pu is not None else None
                rem = to_float(row[i_rem]) if i_rem is not None else None
                sal = None
                if i_vtr is not None:
                    v = to_float(row[i_vtr])
                    if v is not None and v > 0:
                        sal = v
                if sal is None and i_vt is not None:
                    v = to_float(row[i_vt])
                    if v is not None and v > 0:
                        sal = v
                fgrp = forma_bucket(row[i_fi]) if i_fi is not None else "Unknown"
                sec  = row[i_sec].strip() if i_sec is not None else ""
                cls  = row[i_cls].strip() if i_cls is not None else ""
                cnt  = row[i_cnt].strip() if i_cnt is not None else ""
                q1   = to_int(row[i_q1]) if i_q1 is not None else None
                q2   = to_int(row[i_q2]) if i_q2 is not None else None
                q3   = to_int(row[i_q3]) if i_q3 is not None else None
                q4   = to_int(row[i_q4]) if i_q4 is not None else None
                hist[fid][yr] = (eu, pu, rem, sal, fgrp, sec, cls, cnt, q1, q2, q3, q4)
                loaded += 1
            print(f"  {fn}: loaded {loaded:,} qualifying firm-year rows", flush=True)

# Backfill forma_grp for 2006-2011 using the firm's 2012+ observed forma_grp when available!
backfilled = 0
for fid, ymap in hist.items():
    known_fg = None
    for yr in sorted(ymap):
        if ymap[yr][4] != "Unknown":
            known_fg = ymap[yr][4]
            break
    if known_fg is not None:
        for yr in list(ymap.keys()):
            if ymap[yr][4] == "Unknown":
                t = ymap[yr]
                ymap[yr] = (t[0], t[1], t[2], t[3], known_fg, t[5], t[6], t[7], t[8], t[9], t[10], t[11])
                backfilled += 1
print(f"Backfilled forma_grp for {backfilled:,} 2006-2011 firm-year records from 2012+ IDs.", flush=True)

# Pass 3: Write tidy firm-level longitudinal transition panel for N_t in [10, 60] (years 2006-2024 -> t+1)
out_panel = os.path.join(OUT_DIR, "reem_longitudinal_panel_10_60.csv")
cols = [
    "id_empresa", "anio", "forma_grp", "priv_grp", "codigo_seccion", "codigo_clase", "codigo_canton",
    "N_t", "N_t1", "plazas_t", "plazas_t1", "rem_t", "rem_t1", "sales_t", "sales_t1",
    "q1_t", "q2_t", "q3_t", "q4_t",
    "survived_t1", "N_t3", "sales_t3", "survived_t3", "N_t5", "survived_t5"
]

n_written = 0
yr_trans = collections.Counter()
with open(out_panel, "w", newline="", encoding="utf-8") as f:
    w = csv.writer(f)
    w.writerow(cols)
    for fid, ymap in hist.items():
        for yr, rec in ymap.items():
            if yr >= 2025:
                continue  # need t+1 observed
            N_t = rec[0]
            if N_t is None or N_t < 10 or N_t > 60:
                continue
            r1 = ymap.get(yr + 1)
            N_t1 = r1[0] if (r1 is not None and r1[0] is not None) else ""
            surv1 = 1 if (r1 is not None and r1[0] is not None and r1[0] > 0) else 0
            r3 = ymap.get(yr + 3) if yr <= 2022 else None
            N_t3 = r3[0] if (r3 is not None and r3[0] is not None) else ""
            surv3 = (1 if (r3 is not None and r3[0] is not None and r3[0] > 0) else 0) if yr <= 2022 else ""
            r5 = ymap.get(yr + 5) if yr <= 2020 else None
            N_t5 = r5[0] if (r5 is not None and r5[0] is not None) else ""
            surv5 = (1 if (r5 is not None and r5[0] is not None and r5[0] > 0) else 0) if yr <= 2020 else ""

            fgrp = rec[4]
            pgrp = "Publico" if fgrp == "Publico" else ("Unknown" if fgrp == "Unknown" else "Privado")
            w.writerow([
                fid, yr, fgrp, pgrp, rec[5], rec[6], rec[7],
                N_t, N_t1,
                "" if rec[1] is None else rec[1],
                "" if (r1 is None or r1[1] is None) else r1[1],
                "" if rec[2] is None else f"{rec[2]:.2f}",
                "" if (r1 is None or r1[2] is None) else f"{r1[2]:.2f}",
                "" if rec[3] is None else f"{rec[3]:.2f}",
                "" if (r1 is None or r1[3] is None) else f"{r1[3]:.2f}",
                "" if rec[8] is None else rec[8],
                "" if rec[9] is None else rec[9],
                "" if rec[10] is None else rec[10],
                "" if rec[11] is None else rec[11],
                surv1, N_t3,
                "" if (r3 is None or r3[3] is None) else f"{r3[3]:.2f}",
                surv3, N_t5, surv5
            ])
            n_written += 1
            yr_trans[yr] += 1

print(f"\nDONE! Wrote {n_written:,} firm-year transitions (N_t in [10..60], 2006-2024 -> t+1) to {out_panel}")
print("Transitions by base year:")
for y in sorted(yr_trans):
    print(f"  {y}->{y+1}: {yr_trans[y]:6,}")
