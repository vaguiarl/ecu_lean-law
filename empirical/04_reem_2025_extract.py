#!/usr/bin/env python3
"""
Stream-extract INEC REEM 2025 (and historical 2006-2024 panel) using Python's
RFC-compliant csv.reader (properly handling quoted embedded semicolons and
UTF-16LE / UTF-8-SIG encodings across periods).
"""
import zipfile
import io
import os
import csv
import collections
import math
import sys

csv.field_size_limit(sys.maxsize)

DATA_DIR = "/Users/victoraguiar/.gemini/antigravity/scratch/ecuador-labor-law-lean/empirical/data"
OUT_DIR = "/Users/victoraguiar/.gemini/antigravity/scratch/ecuador-labor-law-lean/empirical/processed"
SUB_DIR = os.path.join(DATA_DIR, "reem_zips")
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

def to_int_exact(s):
    v = to_float(s)
    if v is None or v < 0:
        return None
    return int(round(v))

def detect_encoding_and_delim(raw_bytes):
    if raw_bytes.startswith(b"\xff\xfe") or raw_bytes.startswith(b"\xfe\xff"):
        enc = "utf-16"
        sample = raw_bytes[:4000].decode("utf-16", "replace")
    elif raw_bytes.startswith(b"\xef\xbb\xbf"):
        enc = "utf-8-sig"
        sample = raw_bytes[:4000].decode("utf-8-sig", "replace")
    else:
        try:
            sample = raw_bytes[:4000].decode("utf-8")
            enc = "utf-8"
        except UnicodeDecodeError:
            sample = raw_bytes[:4000].decode("latin-1")
            enc = "latin-1"
    first_line = sample.splitlines()[0] if sample.splitlines() else ""
    delim = ";" if first_line.count(";") >= first_line.count(",") else ","
    return enc, delim

def forma_bucket(fi_str):
    s = fi_str.strip().lower()
    if not s:
        return "Unknown"
    if s == "4" or ("sociedad" in s and "con fines" in s):
        return "Sociedad_Lucro"
    if s in ("1", "2", "3") or "persona natural" in s or "rise" in s or "régimen simplificado" in s or "regimen simplificado" in s:
        return "Persona_Natural"
    if s in ("6", "7") or "pública" in s or "publica" in s:
        return "Publico"
    if s in ("5", "8") or "sin fines" in s or "popular" in s:
        return "SinFines_EPS"
    return "Other"

# Order: 2025 FIRST, then 2006-2011, then 2012-2024
sub_paths = sorted(
    [os.path.join(SUB_DIR, f) for f in os.listdir(SUB_DIR) if f.endswith(".zip")],
    key=lambda p: (0 if "2025" in p else (1 if "2006" in p else 2))
)
print("Processing order:", [os.path.basename(p) for p in sub_paths], flush=True)

counts_2025 = collections.Counter()       # (metric, forma_grp, N) -> count
panel_counts = collections.Counter()      # (anio, metric, priv_grp, N) -> count
forma_seen_2025 = collections.Counter()
firm_rows_2025 = 0

firms_out_path = os.path.join(OUT_DIR, "reem_2025_firms_5_120.csv")
firms_cols = [
    "id_empresa", "anio", "forma_institucional", "forma_grp", "unidad_legal_tipo",
    "gsectores", "codigo_seccion", "codigo_provincia",
    "empleo_ult", "plazas_ult", "empleo", "plazas", "empleo_equiv", "plazas_equiv",
    "empleo_ult_hombres", "empleo_ult_mujeres", "plazas_ult_hombres", "plazas_ult_mujeres",
    "remuneraciones", "remuneraciones_hombres", "remuneraciones_mujeres",
    "ventas_totales", "ventas_totales_rimpe", "fecha_inicio_actividad"
]

with open(firms_out_path, "w", newline="", encoding="utf-8") as f_micro:
    w_micro = csv.writer(f_micro)
    w_micro.writerow(firms_cols)

    for zp in sub_paths:
        print(f"\nProcessing {os.path.basename(zp)}...", flush=True)
        with zipfile.ZipFile(zp) as zsub:
            for info in zsub.infolist():
                if not info.filename.lower().endswith((".csv", ".txt")):
                    continue
                print(f"  Streaming {info.filename} ({info.file_size/1e6:.1f} MB uncompressed)...", flush=True)
                with zsub.open(info.filename) as raw_peek:
                    head_bytes = raw_peek.read(8192)
                enc, delim = detect_encoding_and_delim(head_bytes)
                print(f"    encoding={enc}, delim='{delim}'", flush=True)

                with zsub.open(info.filename) as raw_f:
                    txt_f = io.TextIOWrapper(raw_f, encoding=enc, errors="replace", newline="")
                    reader = csv.reader(txt_f, delimiter=delim)
                    header = [h.strip().lower() for h in next(reader)]
                    ncols = len(header)
                    idx = {c: i for i, c in enumerate(header)}

                    i_anio = idx.get("anio")
                    i_fi   = idx.get("forma_institucional")
                    i_eu   = idx.get("empleo_ult")
                    i_pu   = idx.get("plazas_ult")
                    i_em   = idx.get("empleo")
                    i_pl   = idx.get("plazas")
                    i_ee   = idx.get("empleo_equiv")
                    i_pe   = idx.get("plazas_equiv")

                    # Micro indices for 2025
                    micro_keys = [
                        "id_empresa", "unidad_legal_tipo", "gsectores", "codigo_seccion", "codigo_provincia",
                        "empleo_ult_hombres", "empleo_ult_mujeres", "plazas_ult_hombres", "plazas_ult_mujeres",
                        "remuneraciones", "remuneraciones_hombres", "remuneraciones_mujeres",
                        "ventas_totales", "ventas_totales_rimpe", "fecha_inicio_actividad"
                    ]
                    mi = {k: idx.get(k) for k in micro_keys}

                    n_lines = 0
                    bad_len = 0
                    years_seen = collections.Counter()

                    for parts in reader:
                        n_lines += 1
                        if len(parts) != ncols:
                            bad_len += 1
                            continue
                        anio = parts[i_anio].strip()
                        if not anio:
                            continue
                        years_seen[anio] += 1

                        fi = parts[i_fi].strip() if i_fi is not None else ""
                        fgrp = forma_bucket(fi)
                        pgrp = "Publico" if fgrp == "Publico" else "Privado"

                        eu = to_int_exact(parts[i_eu]) if i_eu is not None else None
                        pu = to_int_exact(parts[i_pu]) if i_pu is not None else None

                        if eu is not None and 1 <= eu <= 120:
                            panel_counts[(anio, "empleo_ult", pgrp, eu)] += 1
                            panel_counts[(anio, "empleo_ult", "All", eu)] += 1
                        if pu is not None and 1 <= pu <= 120:
                            panel_counts[(anio, "plazas_ult", pgrp, pu)] += 1
                            panel_counts[(anio, "plazas_ult", "All", pu)] += 1

                        if anio == "2025":
                            forma_seen_2025[(fi, fgrp)] += 1
                            em = to_float(parts[i_em]) if i_em is not None else None
                            pl = to_float(parts[i_pl]) if i_pl is not None else None
                            ee = to_float(parts[i_ee]) if i_ee is not None else None
                            pe = to_float(parts[i_pe]) if i_pe is not None else None

                            for metric_name, val in [
                                ("empleo_ult", eu),
                                ("plazas_ult", pu),
                                ("empleo_round", int(round(em)) if em is not None else None),
                                ("plazas_round", int(round(pl)) if pl is not None else None),
                                ("plazas_equiv_round", int(round(pe)) if pe is not None else None),
                            ]:
                                if val is not None and 1 <= val <= 150:
                                    counts_2025[(metric_name, fgrp, val)] += 1
                                    counts_2025[(metric_name, "All", val)] += 1
                                    if fgrp != "Publico":
                                        counts_2025[(metric_name, "Privado_All", val)] += 1

                            if (eu is not None and 5 <= eu <= 120) or (pu is not None and 5 <= pu <= 120):
                                firm_rows_2025 += 1
                                def g(k):
                                    j = mi[k]
                                    return "" if j is None else parts[j].strip()
                                w_micro.writerow([
                                    g("id_empresa"), anio, fi, fgrp, g("unidad_legal_tipo"),
                                    g("gsectores"), g("codigo_seccion"), g("codigo_provincia"),
                                    "" if eu is None else eu,
                                    "" if pu is None else pu,
                                    "" if em is None else f"{em:.4f}",
                                    "" if pl is None else f"{pl:.4f}",
                                    "" if ee is None else f"{ee:.4f}",
                                    "" if pe is None else f"{pe:.4f}",
                                    g("empleo_ult_hombres"), g("empleo_ult_mujeres"),
                                    g("plazas_ult_hombres"), g("plazas_ult_mujeres"),
                                    g("remuneraciones").replace(",", "."),
                                    g("remuneraciones_hombres").replace(",", "."),
                                    g("remuneraciones_mujeres").replace(",", "."),
                                    g("ventas_totales").replace(",", "."),
                                    g("ventas_totales_rimpe").replace(",", "."),
                                    g("fecha_inicio_actividad")
                                ])

                    print(f"    Processed {n_lines:,} rows (bad_len={bad_len}). Years: {dict(sorted(years_seen.items()))}", flush=True)
                    if "2025" in years_seen:
                        print("    2025 forma_institucional mapping:", flush=True)
                        for (fi_k, fg_k), cnt in forma_seen_2025.most_common():
                            print(f"      {fi_k!r:55s} -> {fg_k:16s} ({cnt:,})", flush=True)
                        print("\n    === IMMEDIATE PREVIEW: REEM 2025 EXACT NOVEMBER IESS HEADCOUNT (N = 18..34) ===", flush=True)
                        print("       N | empleo_ult (All) | empleo_ult (Priv) | plazas_ult (All) | Sociedad_Lucro (eu)", flush=True)
                        for k in range(18, 35):
                            mark = "  <-- N=24" if k == 24 else ("  <-- N=25 (Art.42.33!)" if k == 25 else ("  <-- N=30" if k == 30 else ""))
                            print(f"      {k:2d} | {counts_2025[('empleo_ult','All',k)]:16d} | {counts_2025[('empleo_ult','Privado_All',k)]:17d} | {counts_2025[('plazas_ult','All',k)]:16d} | {counts_2025[('empleo_ult','Sociedad_Lucro',k)]:19d}{mark}", flush=True)

# Write 2025 counts CSV
c25_path = os.path.join(OUT_DIR, "reem_2025_counts.csv")
with open(c25_path, "w", newline="", encoding="utf-8") as f:
    w = csv.writer(f)
    w.writerow(["metric", "forma_grp", "N", "count"])
    for (m, fg, n), cnt in sorted(counts_2025.items()):
        w.writerow([m, fg, n, cnt])

# Write 2006-2025 panel counts CSV
pan_path = os.path.join(OUT_DIR, "reem_panel_counts_2006_2025.csv")
with open(pan_path, "w", newline="", encoding="utf-8") as f:
    w = csv.writer(f)
    w.writerow(["anio", "metric", "priv_grp", "N", "count"])
    for (yr, m, pg, n), cnt in sorted(panel_counts.items()):
        w.writerow([yr, m, pg, n, cnt])

print(f"\nALL DONE! Saved {firm_rows_2025:,} 2025 firms (N=5..120) to {firms_out_path}", flush=True)
