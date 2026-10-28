from pathlib import Path

from docx import Document
from docx.enum.section import WD_SECTION
from docx.enum.text import WD_BREAK, WD_LINE_SPACING
from docx.oxml import OxmlElement
from docx.oxml.ns import qn
from docx.shared import Inches, Pt, RGBColor


OUTPUT = Path(__file__).resolve().parent / "Findrix-Reel-Script-LeeNor-Rewritten.docx"


def set_cell_shading(cell, fill):
    tc_pr = cell._tc.get_or_add_tcPr()
    shading = OxmlElement("w:shd")
    shading.set(qn("w:fill"), fill)
    tc_pr.append(shading)


def set_repeat_table_header(row):
    tr_pr = row._tr.get_or_add_trPr()
    table_header = OxmlElement("w:tblHeader")
    table_header.set(qn("w:val"), "true")
    tr_pr.append(table_header)


def add_label_paragraph(document, label, text):
    paragraph = document.add_paragraph()
    paragraph.paragraph_format.space_after = Pt(4)
    label_run = paragraph.add_run(f"{label}: ")
    label_run.bold = True
    paragraph.add_run(text)
    return paragraph


document = Document()
section = document.sections[0]
section.page_width = Inches(8.5)
section.page_height = Inches(11)
section.top_margin = Inches(0.7)
section.bottom_margin = Inches(0.7)
section.left_margin = Inches(0.8)
section.right_margin = Inches(0.8)

styles = document.styles
styles["Normal"].font.name = "Aptos"
styles["Normal"].font.size = Pt(10.5)
styles["Normal"].font.color.rgb = RGBColor(0, 0, 0)
styles["Normal"].paragraph_format.space_after = Pt(6)
styles["Normal"].paragraph_format.line_spacing = 1.08

for style_name, size in [("Title", 24), ("Heading 1", 16), ("Heading 2", 12)]:
    style = styles[style_name]
    style.font.name = "Aptos Display" if style_name != "Normal" else "Aptos"
    style.font.size = Pt(size)
    style.font.color.rgb = RGBColor(0, 0, 0)
    style.font.bold = True

styles["Title"].paragraph_format.space_after = Pt(8)
styles["Heading 1"].paragraph_format.space_before = Pt(14)
styles["Heading 1"].paragraph_format.space_after = Pt(6)
styles["Heading 2"].paragraph_format.space_before = Pt(10)
styles["Heading 2"].paragraph_format.space_after = Pt(4)

title = document.add_paragraph(style="Title")
title.add_run("Findrix Reel Script for LeeNor")

subtitle = document.add_paragraph()
subtitle.paragraph_format.space_after = Pt(10)
run = subtitle.add_run("Rewritten concept  A brand can win and lose AI search at the same time")
run.bold = True
run.font.size = Pt(12)

intro = document.add_paragraph(
    "This version keeps the production detail and overall volume of the original brief, "
    "but replaces the feature-led opening with one concrete contradiction. The viewer sees "
    "the consequence first, then discovers Findrix as the tool that explains and resolves it."
)

meta = document.add_table(rows=2, cols=3)
meta.autofit = False
widths = [Inches(1.55), Inches(2.15), Inches(2.95)]
for row in meta.rows:
    for index, width in enumerate(widths):
        row.cells[index].width = width
for cell in meta.rows[0].cells:
    set_cell_shading(cell, "1E1E1E")
for index, text in enumerate(["Format", "Primary audience", "Target duration"]):
    run = meta.rows[0].cells[index].paragraphs[0].add_run(text)
    run.bold = True
    run.font.color.rgb = RGBColor(255, 255, 255)
for index, text in enumerate(["Instagram Reel", "Marketers, SEO and GEO teams", "About 60 to 70 seconds"]):
    meta.rows[1].cells[index].paragraphs[0].add_run(text)
set_repeat_table_header(meta.rows[0])

document.add_heading("Production script", level=1)

scenes = [
    (
        "HOOK  0:00 to 0:06",
        "LeeNor on camera. Open on a clean frame, then cut hard to a split screen showing 58.6% and 9.1%. Do not show the Findrix logo yet.",
        "WINNING AI SEARCH / LOSING AI SEARCH",
        "I found a brand that is winning AI search and losing it at the same time."
    ),
    (
        "THE REVEAL  0:06 to 0:15",
        "Show the Simple brand card twice. Label the left side GPT and the right side Google AI Mode. Keep country and category fixed on screen.",
        "Same brand  Same market  Same buyer questions",
        "Simple appears in 58.6% of GPT answers for Australian skincare, but only 9.1% in Google AI Mode. Same brand, same market, same buyer questions."
    ),
    (
        "WHY IT MATTERS  0:15 to 0:24",
        "Two phone screens ask the same category question. Each produces a visibly different shortlist. Return briefly to LeeNor for the final sentence.",
        "One score can hide the engine where you disappear",
        "So a report can call your brand visible while a real customer using another engine never sees it. The engine does not just change the percentage. It changes the competitive reality."
    ),
    (
        "THE LIVE DISCOVERY  0:24 to 0:36",
        "Open Findrix Radar on the Australian skincare market. Toggle between GPT and Google AI Mode, then pause on the confidence ranges. Use one continuous screen recording rather than a montage.",
        "Compare each engine  Keep the market fixed",
        "I found this in the free Findrix Radar. You can open a category, switch between engines, and see which brands actually appear, without averaging four different realities into one neat score."
    ),
    (
        "FROM GAP TO ACTION  0:36 to 0:50",
        "Move from one visibility gap to its linked pages or sources, then show one prepared recommendation. Avoid scrolling through every feature.",
        "One gap  One cause  One next action",
        "And Findrix does not leave you with a chart. It shows where the gap comes from, connects it to the pages and sources behind the answer, and prepares the next fix for your team to review and ship."
    ),
    (
        "REMEASURE  0:50 to 0:59",
        "Show a before and after comparison using the same engine and prompt set. Keep the human review step visible between the two measurements.",
        "Fix  Ship  Measure again",
        "Then it runs the same measurement again, so you can see whether visibility really moved, or the model simply did what models do and changed its answer."
    ),
    (
        "CTA  0:59 to 1:10",
        "Return to LeeNor. Show Radar, the free audit and the promo code as three short visual beats. Keep the code on screen while LeeNor delivers the creator sign-off.",
        "Free Radar  Free AI visibility audit  LEENOR30",
        "Look up your category in Findrix Radar, then run the free AI visibility audit through the link in my bio. Use LEENOR30 for 30% off your first month after the seven-day free trial. And as you already know, the best AI tools are not trending yet, but I am already sharing them. Follow @lifewithleenor to get ahead of the curve."
    ),
]

for heading, visual, on_screen, spoken in scenes:
    document.add_heading(heading, level=2)
    add_label_paragraph(document, "Visual", visual)
    add_label_paragraph(document, "On-screen text", on_screen)
    add_label_paragraph(document, "LeeNor", spoken)

document.add_page_break()
document.add_heading("Caption", level=1)

caption_paragraphs = [
    "A brand can look like an AI-search winner and loser at the same time. 👀",
    "In Findrix Radar, Simple appeared in 58.6% of measured GPT answers for Australian skincare, but only 9.1% in Google AI Mode. Same brand. Same market. Same buyer-question set.",
    "That is why one blended visibility score can be misleading. Your customer does not experience an average of ChatGPT, Gemini, Google AI Mode and Perplexity. They see the shortlist produced by the engine they actually use.",
    "Findrix helps marketing teams separate those realities, find where a brand disappears, connect the gap to the pages and sources behind it, prepare the next fix for human review, and measure the same questions again after the change ships.",
    "Start with the free Findrix Radar or run the free AI visibility audit through the link in my bio. Use code LEENOR30 for 30% off your first month after the seven-day free trial.",
    "And remember, the best AI tools are not trending yet, but I am already sharing them. Follow @lifewithleenor to get ahead of the curve. 💵🚀",
    "Xo, The Queen of AI",
    "#Findrix #FindrixRadar #AIVisibility #GEO #SEO #AIMarketing #B2BMarketing #MarketingTools #SaaSTools #AIInfluencer #TechInfluencer #WomenInTech #WomenInAI #QueenOfAI #TheQueenOfAI",
]

for text in caption_paragraphs:
    document.add_paragraph(text)

document.add_heading("Clean voiceover copy", level=1)
voiceover = (
    "I found a brand that is winning AI search and losing it at the same time. "
    "Simple appears in 58.6% of GPT answers for Australian skincare, but only 9.1% in Google AI Mode. "
    "Same brand, same market, same buyer questions. So a report can call your brand visible while a real customer using another engine never sees it. "
    "The engine does not just change the percentage. It changes the competitive reality. "
    "I found this in the free Findrix Radar. You can open a category, switch between engines, and see which brands actually appear, without averaging four different realities into one neat score. "
    "And Findrix does not leave you with a chart. It shows where the gap comes from, connects it to the pages and sources behind the answer, and prepares the next fix for your team to review and ship. "
    "Then it runs the same measurement again, so you can see whether visibility really moved, or the model simply did what models do and changed its answer. "
    "Look up your category in Findrix Radar, then run the free AI visibility audit through the link in my bio. Use LEENOR30 for 30% off your first month after the seven-day free trial. "
    "And as you already know, the best AI tools are not trending yet, but I am already sharing them. Follow @lifewithleenor to get ahead of the curve."
)
document.add_paragraph(voiceover)

document.add_heading("Fact-check and production notes", level=1)
notes = [
    "The Simple example is based on Findrix Radar research for Australian skincare: 58.6% mention rate in GPT and 9.1% in Google AI Mode.",
    "Radar is a point-in-time visibility measurement, not a product-quality ranking or forecast.",
    "Findrix prepares changes for human review. Do not imply autonomous publishing or guaranteed placement in AI answers.",
    "Keep the promo code on screen during the final creator sign-off so the spoken ending remains natural.",
]
for note in notes:
    paragraph = document.add_paragraph(style="List Bullet")
    paragraph.add_run(note)

document.core_properties.title = "Findrix Reel Script for LeeNor"
document.core_properties.subject = "Rewritten Instagram Reel production script"
document.core_properties.author = "Findrix"
document.save(OUTPUT)
print(OUTPUT)
