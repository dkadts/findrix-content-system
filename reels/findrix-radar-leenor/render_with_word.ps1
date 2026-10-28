$ErrorActionPreference = 'Stop'
$docx = (Resolve-Path 'SMM/articles/reels/findrix-radar-leenor/Findrix-Reel-Script-LeeNor-Product-Focused.docx').Path
$outputDirectory = (Resolve-Path 'SMM/articles/reels/findrix-radar-leenor/qa-render').Path
$pdf = Join-Path $outputDirectory 'Findrix-Reel-Script-LeeNor-Product-Focused.pdf'
$log = Join-Path $outputDirectory 'word-render.log'

Set-Content -LiteralPath $log -Value 'starting'
$word = New-Object -ComObject Word.Application
Add-Content -LiteralPath $log -Value 'word-created'
$word.Visible = $false
$word.DisplayAlerts = 0
$word.AutomationSecurity = 3

try {
    $document = $word.Documents.Open($docx, $false, $true)
    Add-Content -LiteralPath $log -Value 'document-opened'
    $document.ExportAsFixedFormat($pdf, 17, $false, 0, 0, 1, 9999, 0, $true, $true, 1, $true, $true, $false)
    Add-Content -LiteralPath $log -Value 'pdf-exported'
    $document.Close($false)
    Add-Content -LiteralPath $log -Value 'document-closed'
}
finally {
    $word.Quit()
    Add-Content -LiteralPath $log -Value 'word-closed'
}
