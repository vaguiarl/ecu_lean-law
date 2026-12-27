#!/usr/bin/env python3
"""
Clean, deterministic parser & partitioner for the official Defensoría Pública /
Ediciones Legales consolidated Código del Trabajo (Codificación No. 2005-017,
Última Reforma: Suplemento del Registro Oficial 286, 18-V-2026).

Produces:
  sources/codigo_del_trabajo_parsed.json   -- all 663 articles cleanly parsed
  sources/chunks/manifest.json             -- exact partition into balanced modules
  sources/chunks/<module>.json             -- per-module verbatim article slices
"""
import json
import pathlib
import re

BASE = pathlib.Path("/Users/victoraguiar/.gemini/antigravity/scratch/ecuador-labor-law-lean")
RAW_PATH = BASE / "sources" / "codigo_del_trabajo_raw.txt"
OUT_JSON = BASE / "sources" / "codigo_del_trabajo_parsed.json"
CHUNKS_DIR = BASE / "sources" / "chunks"
CHUNKS_DIR.mkdir(parents=True, exist_ok=True)

raw = RAW_PATH.read_text(encoding="utf-8")

# 1. Strip page footers, form feeds, and Ediciones Legales header watermarks
lines = []
for ln in raw.splitlines():
    s = ln.replace("\x0c", "")
    if re.search(r"https://edicioneslegales\.com\.ec/", s):
        continue
    if re.match(r"^\s*Pág\.\s*\d+\s*de\s*\d+\s*$", s):
        continue
    if re.search(r"Piense en el medio ambiente\.\s*Imprima solo de ser necesario", s, re.I):
        continue
    s = re.sub(r"Todos los derechos reservados\.\s*Prohibida su reproducci[óo]n parcial o total\.?", "", s)
    lines.append(s)
clean = "\n".join(lines)

# 2. Detect true Title headers (standalone lines, not prose mentions)
titulo_matches = []
for m in re.finditer(r"(?m)^\s*(T[íi]tulo\s+(?:Preliminar|[IVX]+))\s*$", clean):
    tstr = re.sub(r"\s+", " ", m.group(1).strip())
    rest = [x.strip() for x in clean[m.end():m.end()+200].splitlines() if x.strip()]
    nxt = rest[0] if rest else ""
    titulo_matches.append((m.start(), tstr, nxt))

print(f"Detected {len(titulo_matches)} standalone Títulos:")
for pos, ts, nx in titulo_matches:
    print(f"  {ts:20s} — {nx[:70]}")

# 3. Parse every Article
art_pat = re.compile(r"(?m)^\s*Art\.\s*([0-9]+(?:\.[0-9]+)?(?:\s*-\s*[A-Za-z]+)?)\s*[\.\-]\s*")
matches = list(art_pat.finditer(clean))
assert len(matches) == 663, f"Expected 663 articles, got {len(matches)}"

def active_titulo(pos):
    cur = "Título Preliminar"
    for tpos, tstr, _ in titulo_matches:
        if tpos <= pos:
            cur = tstr
        else:
            break
    return cur

# Match internal CT references ONLY when not immediately followed by "de la Ley / del Código / de esta Constitución"
ref_pat = re.compile(
    r"(?i)(?:Art[íi]culos?|Art\.)\s+([0-9]+(?:\.[0-9]+)?)(?!\s+(?:de\s+la\s+Ley|del\s+C[óo]digo\s+(?:Org|Civil|Penal)|de\s+la\s+Constituci))"
)

articles = []
for i, m in enumerate(matches):
    art_id = re.sub(r"\s+", "", m.group(1))
    start = m.start()
    end = matches[i + 1].start() if i + 1 < len(matches) else len(clean)
    body = clean[start:end].strip()
    if art_id == "637":
        # Strip trailing historical index ("FUENTES DE LA CODIFICACIÓN") after Disposiciones
        cut = re.search(r"(?m)^\s*(?:DISPOSICI[ÓO]N\s+FINAL|FUENTES\s+DE\s+LA\s+(?:ACTUAL\s+)?CODIFICACI[ÓO]N)", body)
        if cut:
            body = body[:cut.start()].strip()

    # Separate normative text from "Nota:" / "Notas:" editorial footnotes
    norm_lines = []
    note_lines = []
    in_note = False
    for ln in body.splitlines():
        if re.match(r"^\s*Nota[s]?\s*:", ln, re.I):
            in_note = True
        if in_note:
            note_lines.append(ln)
        else:
            norm_lines.append(ln)
    norm_body = "\n".join(norm_lines).strip()
    notes_body = "\n".join(note_lines).strip()

    first_lines = " ".join(norm_body.splitlines()[:4])
    is_derogado = bool(re.search(
        r"Art\.\s*[0-9\.]+\s*[\.\-]\s*(?:\.\.\.|\(?\s*Derogad[oa])",
        first_lines, re.I
    )) or (norm_body.strip() == f"Art. {art_id}.-" and bool(re.search(r"derogad", notes_body, re.I)))

    # Extract article rubric (title right after "Art. X.-")
    after_num = norm_body[len(m.group(0)):].strip()
    rubric_m = re.match(r"^([^\.\n]{3,95})\.-", after_num)
    heading = re.sub(r"\s+", " ", rubric_m.group(1).strip()) if rubric_m else (
        "Derogado" if is_derogado else re.sub(r"\s+", " ", after_num[:70]).strip()
    )

    body_after_hdr = norm_body[len(m.group(0)):] if len(norm_body) > len(m.group(0)) else ""
    ref_ids = sorted(set(r for r in ref_pat.findall(body_after_hdr) if r != art_id))
    art_num = int(re.match(r"^(\d+)", art_id).group(1))

    articles.append({
        "idx": i + 1,
        "id": art_id,
        "art_num": art_num,
        "titulo": active_titulo(start),
        "heading": heading,
        "derogado": is_derogado,
        "has_inconst": bool(re.search(r"inconstitucional", body, re.I)),
        "refs_raw": ref_ids,
        "norm_text": norm_body,
        "notes_text": notes_body,
    })

OUT_JSON.write_text(json.dumps(articles, ensure_ascii=False, indent=2), encoding="utf-8")

# 4. Partition cleanly into 16 balanced modules (~35-55 articles each) respecting Title boundaries
PARTITIONS = [
    ("TituloPreliminar",       1,   7,  "Título Preliminar: Disposiciones Fundamentales (Arts. 1–7)"),
    ("TituloI_Cap1_3",         8,  41,  "Título I, Caps. I–III: Contrato Individual, Capacidad y Efectos (Arts. 8–41)"),
    ("TituloI_Cap4_5",        42,  78,  "Título I, Caps. IV–V: Obligaciones, Prohibiciones, Jornadas y Vacaciones (Arts. 42–78)"),
    ("TituloI_Cap6",          79, 116,  "Título I, Cap. VI: Salarios, Sueldos, Utilidades y Bonificaciones (Arts. 79–116)"),
    ("TituloI_Cap7_8",       117, 168,  "Título I, Caps. VII–VIII: Salarios Mínimos, Trabajo de Mujeres y Menores (Arts. 117–168)"),
    ("TituloI_Cap9_11",      169, 219,  "Título I, Caps. IX–XI: Terminación, Desahucio, Despido, Fondos de Reserva y Jubilación Patronal (Arts. 169–219)"),
    ("TituloII_Colectivo",   220, 261,  "Título II: Del Contrato Colectivo de Trabajo (Arts. 220–261)"),
    ("TituloIII_Part1",      262, 304,  "Título III (Parte 1): Servicio Doméstico, Trabajo a Domicilio y Artesanos (Arts. 262–304)"),
    ("TituloIII_Part2",      305, 346,  "Título III (Parte 2): Empleados Privados, Agentes de Comercio, Transporte y Trabajo Agrícola (Arts. 305–346)"),
    ("TituloIV_Part1",       347, 393,  "Título IV (Parte 1): Riesgos del Trabajo — Accidentes, Enfermedades e Indemnizaciones (Arts. 347–393)"),
    ("TituloIV_Part2",       394, 439,  "Título IV (Parte 2): Riesgos del Trabajo — Comisiones, Prevención, Reglamento Interno y Tabla (Arts. 394–439)"),
    ("TituloV_Part1",        440, 488,  "Título V (Parte 1): Asociaciones de Trabajadores, Comité de Empresa e Inicio de Conflictos (Arts. 440–488)"),
    ("TituloV_Part2",        489, 537,  "Título V (Parte 2): Huelga, Paro y Tribunales de Conciliación y Arbitraje (Arts. 489–537)"),
    ("TituloVI_Part1",       538, 582,  "Título VI (Parte 1): Organización, Autoridades, Inspectores, Jurisdicción y Competencia (Arts. 538–582)"),
    ("TituloVI_Part2",       583, 626,  "Título VI (Parte 2): Trámite Sumario, Pruebas, Recursos y Ejecución (Arts. 583–626)"),
    ("TituloVII_VIII",       627, 637,  "Títulos VII y VIII: Sanciones, Desistimiento, Abandono y Prescripción (Arts. 627–637)"),
]

manifest = []
total_assigned = 0
for mod_name, lo, hi, desc in PARTITIONS:
    chunk = [a for a in articles if lo <= a["art_num"] <= hi]
    total_assigned += len(chunk)
    chunk_path = CHUNKS_DIR / f"{mod_name}.json"
    chunk_path.write_text(json.dumps({
        "module": mod_name,
        "description": desc,
        "range": [lo, hi],
        "count": len(chunk),
        "articles": chunk,
    }, ensure_ascii=False, indent=2), encoding="utf-8")
    total_chars = sum(len(a["norm_text"]) + len(a["notes_text"]) for a in chunk)
    manifest.append({
        "module": mod_name,
        "description": desc,
        "range": [lo, hi],
        "count": len(chunk),
        "chars": total_chars,
        "path": str(chunk_path),
    })
    print(f"  {mod_name:24s}: {len(chunk):3d} arts  ({total_chars:6,d} chars)  [{chunk[0]['id']}..{chunk[-1]['id']}]")

assert total_assigned == 663, f"Partition mismatch: {total_assigned} != 663"
(CHUNKS_DIR / "manifest.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2), encoding="utf-8")
print(f"\nSUCCESS: Partitioned all {total_assigned}/663 articles cleanly across {len(PARTITIONS)} modules!")

# Print full text of the brand-new 2025/2026 articles so we know exact law!
print("\n=== BRAND-NEW 2025-2026 STATUTORY PROVISIONS ===")
for target in ["42.2", "42.3", "42.4", "152.4", "218", "262", "262.1"]:
    a = next((x for x in articles if x["id"] == target), None)
    if a:
        print(f"\n--- Art. {a['id']} ---")
        print(a["norm_text"][:500])
        if a["notes_text"]:
            print("NOTES:", a["notes_text"][:300])
