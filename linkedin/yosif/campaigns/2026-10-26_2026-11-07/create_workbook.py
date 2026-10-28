from __future__ import annotations

from datetime import datetime
import os
from pathlib import Path

from openpyxl import Workbook, load_workbook
from openpyxl.formatting.rule import FormulaRule
from openpyxl.styles import Alignment, Border, Font, PatternFill, Side
from openpyxl.worksheet.datavalidation import DataValidation
from openpyxl.worksheet.table import Table, TableStyleInfo


ROOT = Path(__file__).resolve().parent
POSTS_DIR = ROOT / "posts"
OUTPUT = ROOT / os.environ.get(
    "FINDRIX_CALENDAR_FILENAME",
    "yosif-linkedin-calendar-2026-10-26_2026-11-07.xlsx",
)

POSTS = [
    ("2026-10-26", "01-2026-10-26-product-record.md", "Artifact", "Designed banner", "banners/01-product-record.png", "https://developers.openai.com/commerce/guides/get-started"),
    ("2026-10-28", "02-2026-10-28-camera-search.md", "Scene", "Meme concept", "banners/02-camera-search.png", "https://developers.google.com/search/blog/2026/09/web-multimodal-in-sc"),
    ("2026-10-30", "03-2026-10-30-native-reporting.md", "Direct position", "Designed banner", "banners/03-native-reporting.png", "https://blog.google/products-and-platforms/products/shopping/google-shopping-updates-holiday-shopping/"),
    ("2026-11-01", "04-2026-11-01-sponsored-is-not-organic.md", "Dry observation", "Meme concept", "banners/04-sponsored-vs-organic.png", "https://openai.com/index/reimagining-advertising-with-ai/"),
    ("2026-11-03", "05-2026-11-03-missing-column.md", "Practical diagnosis", "Designed banner", "banners/05-missing-column.png", "https://developers.openai.com/commerce/guides/get-started\nhttps://blog.google/products-and-platforms/products/shopping/google-shopping-updates-holiday-shopping/"),
    ("2026-11-05", "06-2026-11-05-ownership-problem.md", "Founder synthesis", "No visual", "", "October 2026 industry radar dossier"),
    ("2026-11-07", "07-2026-11-07-stop-one-number.md", "Decision", "Designed banner", "banners/07-four-surfaces.png", "October 2026 industry radar dossier"),
]


def parse_post(path: Path) -> tuple[str, str]:
    text = path.read_text(encoding="utf-8")
    lines = text.splitlines()
    title = lines[0].removeprefix("# ").strip()
    start = lines.index("## Copy") + 1
    end = lines.index("## Source") if "## Source" in lines else lines.index("## Sources")
    copy = "\n".join(lines[start:end]).strip()
    return title, copy


def build() -> None:
    workbook = Workbook()
    calendar = workbook.active
    calendar.title = "Content Calendar"
    calendar.sheet_view.showGridLines = False
    calendar.freeze_panes = "A4"

    calendar["A1"] = "Yosif LinkedIn content calendar"
    calendar["A1"].font = Font(name="Arial", size=16, bold=True, color="111111")
    calendar["A2"] = "26 October–7 November 2026 · every other day · 7 posts"
    calendar["A2"].font = Font(name="Arial", size=10, italic=True, color="616161")

    headers = [
        "Date", "Day", "Status", "Title", "Hook", "Full copy", "Characters",
        "Dramatic engine", "Visual mode", "Banner path", "Source", "Owner", "Review notes",
    ]
    calendar.append(headers)

    for date_text, filename, engine, visual_mode, banner_path, source in POSTS:
        title, copy = parse_post(POSTS_DIR / filename)
        date_value = datetime.strptime(date_text, "%Y-%m-%d")
        hook = copy.split("\n", 1)[0]
        calendar.append([
            date_value,
            date_value.strftime("%A"),
            "Draft — Human Gate 2",
            title,
            hook,
            copy,
            len(copy),
            engine,
            visual_mode,
            banner_path,
            source,
            "Yosif Merman",
            "",
        ])

    table = Table(displayName="YosifContentCalendar", ref=f"A3:M{calendar.max_row}")
    table.tableStyleInfo = TableStyleInfo(
        name="TableStyleMedium2",
        showFirstColumn=False,
        showLastColumn=False,
        showRowStripes=True,
        showColumnStripes=False,
    )
    calendar.add_table(table)

    header_fill = PatternFill("solid", fgColor="111111")
    mint_fill = PatternFill("solid", fgColor="CBFBE1")
    amber_fill = PatternFill("solid", fgColor="FFF2CC")
    light_border = Border(bottom=Side(style="thin", color="D9D9D9"))

    for cell in calendar[3]:
        cell.fill = header_fill
        cell.font = Font(name="Arial", size=10, bold=True, color="FFFFFF")
        cell.alignment = Alignment(horizontal="center", vertical="center")

    for row in calendar.iter_rows(min_row=4, max_row=calendar.max_row):
        for cell in row:
            cell.font = Font(name="Arial", size=10, color="111111")
            cell.alignment = Alignment(vertical="top")
            cell.border = light_border
        row[0].number_format = "yyyy-mm-dd"
        row[2].fill = amber_fill
        row[5].alignment = Alignment(wrap_text=True, vertical="top")
        row[9].alignment = Alignment(wrap_text=True, vertical="top")
        row[10].alignment = Alignment(wrap_text=True, vertical="top")

    status_validation = DataValidation(
        type="list",
        formula1='"Draft — Human Gate 2,Approved,Scheduled,Published,Needs revision"',
        allow_blank=False,
    )
    calendar.add_data_validation(status_validation)
    status_validation.add(f"C4:C{calendar.max_row}")
    calendar.conditional_formatting.add(
        f"C4:C{calendar.max_row}",
        FormulaRule(formula=["C4=\"Approved\""], fill=mint_fill),
    )

    widths = {
        "A": 13, "B": 12, "C": 24, "D": 36, "E": 42, "F": 88, "G": 12,
        "H": 20, "I": 24, "J": 38, "K": 52, "L": 18, "M": 38,
    }
    for column, width in widths.items():
        calendar.column_dimensions[column].width = width
    calendar.row_dimensions[1].height = 24
    calendar.row_dimensions[2].height = 20
    calendar.row_dimensions[3].height = 30
    for row_index in range(4, calendar.max_row + 1):
        calendar.row_dimensions[row_index].height = 210

    sources = workbook.create_sheet("Sources and Review")
    sources.sheet_view.showGridLines = False
    sources["A1"] = "Sources and review rules"
    sources["A1"].font = Font(name="Arial", size=16, bold=True, color="111111")
    source_rows = [
        ["Source", "Role", "Checked", "URL"],
        ["OpenAI Agentic Commerce", "Product-feed documentation", datetime(2026, 10, 26), "https://developers.openai.com/commerce/guides/get-started"],
        ["Google agentic commerce update", "Merchant Center and AI shopping", datetime(2026, 10, 26), "https://blog.google/products-and-platforms/products/shopping/google-shopping-updates-holiday-shopping/"],
        ["Google multimodal Search reporting", "Search Console announcement", datetime(2026, 10, 26), "https://developers.google.com/search/blog/2026/09/web-multimodal-in-sc"],
        ["OpenAI Ads", "Sponsored Agents announcement", datetime(2026, 10, 26), "https://openai.com/index/reimagining-advertising-with-ai/"],
    ]
    for row_index, values in enumerate(source_rows, start=3):
        for col_index, value in enumerate(values, start=1):
            sources.cell(row=row_index, column=col_index, value=value)
    source_table = Table(displayName="CampaignSources", ref="A3:D7")
    source_table.tableStyleInfo = TableStyleInfo(name="TableStyleMedium2", showRowStripes=True)
    sources.add_table(source_table)
    for cell in sources[3]:
        cell.fill = header_fill
        cell.font = Font(name="Arial", size=10, bold=True, color="FFFFFF")
    for row in sources.iter_rows(min_row=4, max_row=7):
        row[2].number_format = "yyyy-mm-dd"
        for cell in row:
            cell.font = Font(name="Arial", size=10, color="111111")
            cell.alignment = Alignment(vertical="top", wrap_text=True)

    sources["A10"] = "Human Gate 2"
    sources["A10"].font = Font(name="Arial", size=12, bold=True, color="111111")
    checks = [
        "Check every claim against the listed original source.",
        "Confirm current Findrix capabilities before retaining product references.",
        "Read each post aloud and remove any phrase Yosif would not say.",
        "Confirm generated concepts cannot be mistaken for real Findrix events.",
        "Replace a generated visual with a real screenshot or photo whenever stronger evidence exists.",
    ]
    for index, check in enumerate(checks, start=11):
        sources.cell(index, 1, "□")
        sources.cell(index, 2, check)
        sources.cell(index, 1).font = Font(name="Arial", size=11)
        sources.cell(index, 2).font = Font(name="Arial", size=10)
    sources.column_dimensions["A"].width = 36
    sources.column_dimensions["B"].width = 58
    sources.column_dimensions["C"].width = 14
    sources.column_dimensions["D"].width = 72
    sources.freeze_panes = "A3"

    workbook.save(OUTPUT)

    check = load_workbook(OUTPUT, data_only=False)
    assert check.sheetnames == ["Content Calendar", "Sources and Review"]
    assert check["Content Calendar"].max_row == 10
    assert check["Content Calendar"]["A4"].value == datetime(2026, 10, 26)
    assert check["Content Calendar"]["A10"].value == datetime(2026, 11, 7)
    assert check["Content Calendar"]["F4"].value.startswith("OpenAI now tells merchants")


if __name__ == "__main__":
    build()
