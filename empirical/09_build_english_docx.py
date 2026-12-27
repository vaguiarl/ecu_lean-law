#!/usr/bin/env python3
"""
Build a publication-grade English Microsoft Word (.docx) document using Pandoc
plus clean OOXML XML styling (navy headers, subtle zebra rows, borders, padding,
non-splitting rows, repeating table headers, executive page margins, and clean
heading typography).
"""
import os
import subprocess
import zipfile
import xml.etree.ElementTree as ET

SCRATCH = "/Users/victoraguiar/.gemini/antigravity/brain/f6c9b182-cf03-43c9-8dc5-21facf1243e1/scratch"
OUT_WORKSPACE = "/Users/victoraguiar/.gemini/antigravity/scratch/ecuador-labor-law-lean/empirical"

MD_PATH   = os.path.join(SCRATCH, "working_paper_en.md")
REF_DOCX  = os.path.join(SCRATCH, "custom_reference.docx")
RAW_DOCX  = os.path.join(SCRATCH, "raw_out.docx")
FINAL_DOCX = os.path.join(OUT_WORKSPACE, "Debugging_Labor_Laws_Ecuador_2026_Working_Paper.docx")

W_NS = "http://schemas.openxmlformats.org/wordprocessingml/2006/main"
ET.register_namespace("w", W_NS)

def w_tag(name):
    return f"{{{W_NS}}}{name}"

# Step 1: Export pandoc's default reference.docx and customize page margins + styles
subprocess.run(["pandoc", "-o", REF_DOCX, "--print-default-data-file", "reference.docx"], check=True)

def patch_zip(src_zip, dst_zip, mutators):
    with zipfile.ZipFile(src_zip, "r") as zin, zipfile.ZipFile(dst_zip, "w", zipfile.ZIP_DEFLATED) as zout:
        for item in zin.infolist():
            data = zin.read(item.filename)
            if item.filename in mutators:
                data = mutators[item.filename](data)
            zout.writestr(item, data)

def customize_styles(xml_bytes):
    root = ET.fromstring(xml_bytes)
    # Set crisp modern font (Calibri / Arial fallback) & executive navy heading colors
    style_colors = {
        "Title": ("0F172A", "36", True),       # 18 pt bold navy
        "Subtitle": ("1E3A8A", "23", False),   # 11.5 pt royal blue
        "Author": ("475569", "20", False),     # 10 pt slate
        "Date": ("64748B", "19", False),       # 9.5 pt gray
        "Heading1": ("0F172A", "26", True),    # 13 pt bold navy
        "Heading2": ("1E3A8A", "22", True),    # 11 pt bold blue
        "Heading3": ("1E3A8A", "20", True),    # 10 pt bold blue
        "BodyText": ("1F2937", "20", False),   # 10 pt charcoal
        "Normal": ("1F2937", "20", False),     # 10 pt charcoal
        "FirstParagraph": ("1F2937", "20", False),
        "Compact": ("1F2937", "19", False),
        "ImageCaption": ("475569", "17", False), # 8.5 pt slate
        "Caption": ("475569", "17", False),
        "BlockText": ("1E293B", "19", False),
        "SourceCode": ("0F172A", "16", False),   # 8 pt crisp monospace code
    }
    for st in root.findall(w_tag("style")):
        sid = st.attrib.get(w_tag("styleId"), "")
        if sid in style_colors:
            hex_col, sz_val, is_bold = style_colors[sid]
            rPr = st.find(w_tag("rPr"))
            if rPr is None:
                rPr = ET.SubElement(st, w_tag("rPr"))
            # Font
            rFonts = rPr.find(w_tag("rFonts"))
            if rFonts is None:
                rFonts = ET.SubElement(rPr, w_tag("rFonts"))
            font_name = "Consolas" if sid == "SourceCode" else "Calibri"
            for attr in ("ascii", "hAnsi", "cs"):
                rFonts.attrib[w_tag(attr)] = font_name
            for attr in ("asciiTheme", "hAnsiTheme", "csTheme"):
                rFonts.attrib.pop(w_tag(attr), None)
            # Color
            col = rPr.find(w_tag("color"))
            if col is None:
                col = ET.SubElement(rPr, w_tag("color"))
            col.attrib[w_tag("val")] = hex_col
            col.attrib.pop(w_tag("themeColor"), None)
            # Size
            for stag in ("sz", "szCs"):
                sz = rPr.find(w_tag(stag))
                if sz is None:
                    sz = ET.SubElement(rPr, w_tag(stag))
                sz.attrib[w_tag("val")] = sz_val
            if is_bold and rPr.find(w_tag("b")) is None:
                ET.SubElement(rPr, w_tag("b"))

            # Add clean bottom border under Heading1 & subtle blue-left border on BlockText
            if sid == "Heading1":
                pPr = st.find(w_tag("pPr"))
                if pPr is None:
                    pPr = ET.SubElement(st, w_tag("pPr"))
                pBdr = pPr.find(w_tag("pBdr"))
                if pBdr is None:
                    pBdr = ET.SubElement(pPr, w_tag("pBdr"))
                bot = pBdr.find(w_tag("bottom"))
                if bot is None:
                    bot = ET.SubElement(pBdr, w_tag("bottom"))
                bot.attrib[w_tag("val")] = "single"
                bot.attrib[w_tag("sz")] = "10"
                bot.attrib[w_tag("space")] = "4"
                bot.attrib[w_tag("color")] = "1E3A8A"
            elif sid == "BlockText":
                pPr = st.find(w_tag("pPr"))
                if pPr is None:
                    pPr = ET.SubElement(st, w_tag("pPr"))
                shd = pPr.find(w_tag("shd"))
                if shd is None:
                    shd = ET.SubElement(pPr, w_tag("shd"))
                shd.attrib[w_tag("val")] = "clear"
                shd.attrib[w_tag("color")] = "auto"
                shd.attrib[w_tag("fill")] = "F1F5F9"
                pBdr = pPr.find(w_tag("pBdr"))
                if pBdr is None:
                    pBdr = ET.SubElement(pPr, w_tag("pBdr"))
                left = pBdr.find(w_tag("left"))
                if left is None:
                    left = ET.SubElement(pBdr, w_tag("left"))
                left.attrib[w_tag("val")] = "single"
                left.attrib[w_tag("sz")] = "18"
                left.attrib[w_tag("space")] = "8"
                left.attrib[w_tag("color")] = "1E3A8A"
            elif sid == "SourceCode":
                pPr = st.find(w_tag("pPr"))
                if pPr is None:
                    pPr = ET.SubElement(st, w_tag("pPr"))
                shd = pPr.find(w_tag("shd"))
                if shd is None:
                    shd = ET.SubElement(pPr, w_tag("shd"))
                shd.attrib[w_tag("val")] = "clear"
                shd.attrib[w_tag("color")] = "auto"
                shd.attrib[w_tag("fill")] = "F8FAFC"
                pBdr = pPr.find(w_tag("pBdr"))
                if pBdr is None:
                    pBdr = ET.SubElement(pPr, w_tag("pBdr"))
                for bside, bsz, bcol in (
                    ("top", "4", "CBD5E1"),
                    ("bottom", "4", "CBD5E1"),
                    ("right", "4", "CBD5E1"),
                    ("left", "14", "334155"),
                ):
                    el = pBdr.find(w_tag(bside))
                    if el is None:
                        el = ET.SubElement(pBdr, w_tag(bside))
                    el.attrib[w_tag("val")] = "single"
                    el.attrib[w_tag("sz")] = bsz
                    el.attrib[w_tag("space")] = "6"
                    el.attrib[w_tag("color")] = bcol
                sp = pPr.find(w_tag("spacing"))
                if sp is None:
                    sp = ET.SubElement(pPr, w_tag("spacing"))
                sp.attrib[w_tag("before")] = "40"
                sp.attrib[w_tag("after")] = "40"
                sp.attrib[w_tag("line")] = "210"
                sp.attrib[w_tag("lineRule")] = "auto"

    return ET.tostring(root, encoding="utf-8", xml_declaration=True)

def customize_ref_doc(xml_bytes):
    root = ET.fromstring(xml_bytes)
    # Set clean 0.75-inch margins on letter paper (1080 dxa = 0.75 in)
    for sectPr in root.iter(w_tag("sectPr")):
        pgMar = sectPr.find(w_tag("pgMar"))
        if pgMar is None:
            pgMar = ET.SubElement(sectPr, w_tag("pgMar"))
        pgMar.attrib[w_tag("top")] = "1008"    # 0.70 in
        pgMar.attrib[w_tag("bottom")] = "1008"
        pgMar.attrib[w_tag("left")] = "1080"   # 0.75 in
        pgMar.attrib[w_tag("right")] = "1080"
    return ET.tostring(root, encoding="utf-8", xml_declaration=True)

REF_STYLED = os.path.join(SCRATCH, "custom_reference_styled.docx")
patch_zip(REF_DOCX, REF_STYLED, {
    "word/styles.xml": customize_styles,
    "word/document.xml": customize_ref_doc,
})

# Step 2: Run pandoc to generate RAW_DOCX with embedded high-DPI PNGs & native Word OMML equations
subprocess.run([
    "pandoc", MD_PATH,
    "-o", RAW_DOCX,
    f"--reference-doc={REF_STYLED}",
    "--from=markdown+pipe_tables+yaml_metadata_block+implicit_figures+tex_math_dollars",
    "--standalone"
], check=True)

# Step 3: Post-process word/document.xml to style ALL tables professionally!
def polish_document_tables(xml_bytes):
    root = ET.fromstring(xml_bytes)
    for tbl in root.iter(w_tag("tbl")):
        tblPr = tbl.find(w_tag("tblPr"))
        if tblPr is None:
            tblPr = ET.Element(w_tag("tblPr"))
            tbl.insert(0, tblPr)

        # Full-width table (100% = 5000 pct)
        tblW = tblPr.find(w_tag("tblW"))
        if tblW is None:
            tblW = ET.SubElement(tblPr, w_tag("tblW"))
        tblW.attrib[w_tag("w")] = "5000"
        tblW.attrib[w_tag("type")] = "pct"

        # Clean crisp slate borders
        old_bdr = tblPr.find(w_tag("tblBorders"))
        if old_bdr is not None:
            tblPr.remove(old_bdr)
        bdr = ET.SubElement(tblPr, w_tag("tblBorders"))
        for side in ("top", "bottom", "left", "right", "insideH", "insideV"):
            el = ET.SubElement(bdr, w_tag(side))
            el.attrib[w_tag("val")] = "single"
            el.attrib[w_tag("sz")] = "4"
            el.attrib[w_tag("space")] = "0"
            el.attrib[w_tag("color")] = "CBD5E1"

        # Generous cell margins (padding)
        old_mar = tblPr.find(w_tag("tblCellMar"))
        if old_mar is not None:
            tblPr.remove(old_mar)
        mar = ET.SubElement(tblPr, w_tag("tblCellMar"))
        for side, val in (("top", "75"), ("bottom", "75"), ("left", "105"), ("right", "105")):
            el = ET.SubElement(mar, w_tag(side))
            el.attrib[w_tag("w")] = val
            el.attrib[w_tag("type")] = "dxa"

        # Style rows: header row navy + white bold; even body rows #F8FAFC; cantSplit everywhere
        rows = tbl.findall(w_tag("tr"))
        for r_idx, tr in enumerate(rows):
            trPr = tr.find(w_tag("trPr"))
            if trPr is None:
                trPr = ET.Element(w_tag("trPr"))
                tr.insert(0, trPr)
            if trPr.find(w_tag("cantSplit")) is None:
                ET.SubElement(trPr, w_tag("cantSplit"))
            if r_idx == 0 and trPr.find(w_tag("tblHeader")) is None:
                ET.SubElement(trPr, w_tag("tblHeader"))

            fill_hex = "0F172A" if r_idx == 0 else ("F8FAFC" if r_idx % 2 == 0 else "FFFFFF")
            for tc in tr.findall(w_tag("tc")):
                tcPr = tc.find(w_tag("tcPr"))
                if tcPr is None:
                    tcPr = ET.Element(w_tag("tcPr"))
                    tc.insert(0, tcPr)
                old_shd = tcPr.find(w_tag("shd"))
                if old_shd is not None:
                    tcPr.remove(old_shd)
                shd = ET.SubElement(tcPr, w_tag("shd"))
                shd.attrib[w_tag("val")] = "clear"
                shd.attrib[w_tag("color")] = "auto"
                shd.attrib[w_tag("fill")] = fill_hex

                # Adjust cell font size (8.5pt inside tables) & white bold text on header
                for p in tc.findall(w_tag("p")):
                    pPr = p.find(w_tag("pPr"))
                    if pPr is None:
                        pPr = ET.Element(w_tag("pPr"))
                        p.insert(0, pPr)
                    sp = pPr.find(w_tag("spacing"))
                    if sp is None:
                        sp = ET.SubElement(pPr, w_tag("spacing"))
                    sp.attrib[w_tag("before")] = "20"
                    sp.attrib[w_tag("after")] = "20"
                    sp.attrib[w_tag("line")] = "220"
                    sp.attrib[w_tag("lineRule")] = "auto"
                    for r in p.findall(w_tag("r")):
                        rPr = r.find(w_tag("rPr"))
                        if rPr is None:
                            rPr = ET.Element(w_tag("rPr"))
                            r.insert(0, rPr)
                        for stag in ("sz", "szCs"):
                            sz = rPr.find(w_tag(stag))
                            if sz is None:
                                sz = ET.SubElement(rPr, w_tag(stag))
                            sz.attrib[w_tag("val")] = "17" # 8.5 pt crisp table text
                        if r_idx == 0:
                            col = rPr.find(w_tag("color"))
                            if col is None:
                                col = ET.SubElement(rPr, w_tag("color"))
                            col.attrib[w_tag("val")] = "FFFFFF"
                            if rPr.find(w_tag("b")) is None:
                                ET.SubElement(rPr, w_tag("b"))

    return ET.tostring(root, encoding="utf-8", xml_declaration=True)

patch_zip(RAW_DOCX, FINAL_DOCX, {
    "word/styles.xml": customize_styles,
    "word/document.xml": polish_document_tables,
})
print(f"Successfully generated polished Word document: {FINAL_DOCX} ({os.path.getsize(FINAL_DOCX)/1e6:.2f} MB)")
