from copy import copy
from datetime import datetime
from pathlib import Path

from openpyxl import load_workbook


ROOT = Path(__file__).resolve().parent
SOURCE = ROOT / "2026-10-26_2026-11-07" / "yosif-linkedin-calendar-2026-10-26_2026-11-07-updated.xlsx"
OUTPUT = ROOT / "yosif-linkedin-calendar-2026-10-26_2026-11-14.xlsx"

EXTENSION = [
    (
        datetime(2026, 11, 9),
        "Monday",
        "PLANNED — HUMAN GATE 1",
        "Audit ten products across five records",
        "If one product has five records, a content calendar is not the first thing to audit",
        "Draft after evidence and topic approval",
        "Practical audit",
        "Designed banner",
        "2026-11-09_2026-11-14/banners/01-audit-ten-products.png",
        "Approved October industry radar sources",
        "Yosif / Findrix marketing",
        "Validate the audit method and examples before drafting",
    ),
    (
        datetime(2026, 11, 11),
        "Wednesday",
        "PLANNED — HUMAN GATE 1",
        "The handoff is the strategy",
        "Most AI visibility problems survive because the diagnosis and the owner live in different teams",
        "Draft after evidence and topic approval",
        "Operating observation",
        "No visual",
        "",
        "Approved October industry radar sources",
        "Yosif / Findrix marketing",
        "Keep this post text-only",
    ),
    (
        datetime(2026, 11, 13),
        "Friday",
        "PLANNED — HUMAN GATE 1",
        "Track the fix, not just the score",
        "A visibility score cannot tell the team whether the correction reached the answer",
        "Draft after evidence and topic approval",
        "Decision workflow",
        "Designed banner",
        "2026-11-09_2026-11-14/banners/02-track-the-fix.png",
        "Approved Findrix correction and remeasurement methodology",
        "Yosif / Findrix marketing",
        "Confirm the workflow against current product truth before drafting",
    ),
]


def clone_row_style(sheet, source_row: int, target_row: int) -> None:
    for column in range(1, sheet.max_column + 1):
        source = sheet.cell(source_row, column)
        target = sheet.cell(target_row, column)
        if source.has_style:
            target._style = copy(source._style)
        target.number_format = source.number_format
        target.alignment = copy(source.alignment)
        target.border = copy(source.border)
        target.fill = copy(source.fill)
        target.font = copy(source.font)
    sheet.row_dimensions[target_row].height = sheet.row_dimensions[source_row].height


def build() -> None:
    workbook = load_workbook(SOURCE)
    sheet = workbook["Content Calendar"]
    sheet["A1"] = "Yosif LinkedIn content calendar | 26 October–14 November 2026"

    for row_number, item in enumerate(EXTENSION, start=11):
        clone_row_style(sheet, 10, row_number)
        date, day, status, title, hook, copy_text, engine, visual_mode, banner, source, owner, notes = item
        values = [
            date,
            day,
            status,
            title,
            hook,
            copy_text,
            len(copy_text),
            engine,
            visual_mode,
            banner,
            source,
            owner,
            notes,
        ]
        for column, value in enumerate(values, start=1):
            sheet.cell(row_number, column, value)

    for table in sheet.tables.values():
        table.ref = "A3:M13"

    workbook.save(OUTPUT)

    check = load_workbook(OUTPUT, data_only=True)["Content Calendar"]
    assert check.max_row == 13
    assert check["A4"].value == datetime(2026, 10, 26)
    assert check["A13"].value == datetime(2026, 11, 13)
    assert check["J12"].value is None


if __name__ == "__main__":
    build()
