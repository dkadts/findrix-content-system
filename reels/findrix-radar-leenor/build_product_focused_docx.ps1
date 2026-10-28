$ErrorActionPreference = 'Stop'

$projectDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$templatePath = Join-Path $projectDir 'Findrix-Reel-Script-LeeNor-Rewritten.docx'
$outputPath = Join-Path $projectDir 'Findrix-Reel-Script-LeeNor-Product-Focused.docx'
$tempRoot = Join-Path $env:TEMP ('findrix-reel-docx-' + [guid]::NewGuid().ToString('N'))
$resolvedTempBase = [System.IO.Path]::GetFullPath($env:TEMP).TrimEnd('\') + '\'
$resolvedTempRoot = [System.IO.Path]::GetFullPath($tempRoot)
if (-not $resolvedTempRoot.StartsWith($resolvedTempBase, [System.StringComparison]::OrdinalIgnoreCase)) {
    throw 'Refusing to use a temporary directory outside the system temp folder.'
}

function Escape-Xml([string]$Text) {
    return [System.Security.SecurityElement]::Escape($Text)
}

function New-Run([string]$Text, [bool]$Bold = $false, [string]$Color = '000000', [int]$Size = 21) {
    $escaped = Escape-Xml $Text
    $boldXml = if ($Bold) { '<w:b/>' } else { '' }
    return "<w:r><w:rPr>$boldXml<w:color w:val=`"$Color`"/><w:sz w:val=`"$Size`"/><w:szCs w:val=`"$Size`"/></w:rPr><w:t xml:space=`"preserve`">$escaped</w:t></w:r>"
}

function New-Paragraph([string]$Text, [string]$Style = '', [bool]$Bold = $false, [string]$Color = '000000', [int]$Size = 21, [int]$Before = 0, [int]$After = 120, [bool]$KeepNext = $false) {
    $styleXml = if ($Style) { "<w:pStyle w:val=`"$Style`"/>" } else { '' }
    $keepXml = if ($KeepNext) { '<w:keepNext/>' } else { '' }
    $run = New-Run $Text $Bold $Color $Size
    return "<w:p><w:pPr>$styleXml$keepXml<w:spacing w:before=`"$Before`" w:after=`"$After`" w:line=`"276`" w:lineRule=`"auto`"/></w:pPr>$run</w:p>"
}

function New-LabelParagraph([string]$Label, [string]$Text) {
    $labelRun = New-Run ($Label + ': ') $true '000000' 21
    $textRun = New-Run $Text $false '000000' 21
    return "<w:p><w:pPr><w:spacing w:after=`"120`" w:line=`"276`" w:lineRule=`"auto`"/></w:pPr>$labelRun$textRun</w:p>"
}

function New-Bullet([string]$Text) {
    $run = New-Run ('•  ' + $Text) $false '000000' 21
    return "<w:p><w:pPr><w:ind w:left=`"360`" w:hanging=`"220`"/><w:spacing w:after=`"70`" w:line=`"276`" w:lineRule=`"auto`"/></w:pPr>$run</w:p>"
}

function New-PageBreak {
    return '<w:p><w:r><w:br w:type="page"/></w:r></w:p>'
}

Add-Type -AssemblyName System.IO.Compression.FileSystem
New-Item -ItemType Directory -Path $tempRoot | Out-Null
[System.IO.Compression.ZipFile]::ExtractToDirectory($templatePath, $tempRoot)

$documentXmlPath = Join-Path $tempRoot 'word\document.xml'
$oldXml = Get-Content -LiteralPath $documentXmlPath -Raw -Encoding UTF8
$sectionProperties = [regex]::Match($oldXml, '<w:sectPr[\s\S]*?</w:sectPr>').Value
if (-not $sectionProperties) {
    throw 'Could not preserve section properties from the DOCX template.'
}

$body = New-Object System.Collections.Generic.List[string]
$body.Add((New-Paragraph 'Findrix Reel Script for LeeNor' 'Title' $true '000000' 48 0 100 $true))
$body.Add((New-Paragraph 'Product focused version' '' $true '000000' 26 0 160 $true))
$body.Add((New-Paragraph 'A short product demonstration built around one concrete fashion shopping question. The viewer sees the buyer blind spot first, then watches Findrix turn it into a reviewable action.' '' $false '000000' 21 0 180 $false))
$body.Add((New-LabelParagraph 'Length' 'Approximately 60 to 70 seconds'))
$body.Add((New-LabelParagraph 'Core idea' 'Show what Findrix reveals without inventing a result from the four AI tools.'))

$sections = @(
    @('1  Result first', '0:00 to 0:07', 'Four AI answers appear side by side. Immediately switch to the Findrix comparison screen with clear labels: APPEARS, MISSING, SOURCE.', 'Before someone visits your website, they can ask AI what to buy. But do you know whether your brand appears in that answer?'),
    @('2  The test', '0:07 to 0:16', 'Type the same question into ChatGPT, Gemini, Google AI Mode and Perplexity. Show the exact prompt on screen.', 'I tested one simple shopping question across four AI tools: where should I buy a black wool coat under five hundred dollars that will last?'),
    @('3  The blind spot', '0:16 to 0:25', 'Show the answers quickly, then zoom out. Do not claim that they differ unless the recorded test proves it.', 'Reading these chats one by one does not tell a brand what is happening at scale. That is the blind spot Findrix is built to solve.'),
    @('4  Show the product', '0:25 to 0:39', 'Open Findrix. Show real interface footage comparing brand appearances and connected sources across AI products.', 'Findrix tracks how your company appears across AI answers. You can see where the brand is mentioned, where it is missing and which cited sources are connected to the answer.'),
    @('5  Turn visibility into action', '0:39 to 0:52', 'Open one real issue in Findrix. Show the related page or missing fact, then a proposed correction awaiting human review.', 'Instead of leaving you with another visibility score, Findrix connects the problem to something your team can review and fix, then measure again after the change goes live.'),
    @('6  Call to action', '0:52 to 1:06', 'Return to LeeNor. Show the audit page. Display the promo code only after it is confirmed active.', 'If you want to see what AI is telling customers about your company, run the free Findrix audit through my link. And as you already know, the best AI tools are not trending yet, but I am already sharing them. Follow @lifewithleenor to get ahead of the curve.')
)

foreach ($section in $sections) {
    $body.Add((New-Paragraph $section[0] 'Heading1' $true '000000' 30 240 40 $true))
    $body.Add((New-Paragraph $section[1] '' $true '18A957' 20 0 90 $true))
    $body.Add((New-LabelParagraph 'Visual' $section[2]))
    if ($section[0] -eq '2  The test') {
        $body.Add((New-LabelParagraph 'On screen prompt' 'I am looking for a black wool coat under $500 that will last for years. Which brands should I consider?'))
    }
    $body.Add((New-LabelParagraph 'LeeNor' $section[3]))
}

$body.Add((New-PageBreak))
$body.Add((New-Paragraph 'Clean voiceover' 'Heading1' $true '000000' 30 0 140 $true))
$voiceover = @(
    'Before someone visits your website, they can ask AI what to buy. But do you know whether your brand appears in that answer?',
    'I tested one simple shopping question across four AI tools: where should I buy a black wool coat under five hundred dollars that will last?',
    'Reading these chats one by one does not tell a brand what is happening at scale. That is the blind spot Findrix is built to solve.',
    'Findrix tracks how your company appears across AI answers. You can see where the brand is mentioned, where it is missing and which cited sources are connected to the answer.',
    'Instead of leaving you with another visibility score, Findrix connects the problem to something your team can review and fix, then measure again after the change goes live.',
    'If you want to see what AI is telling customers about your company, run the free Findrix audit through my link.',
    'And as you already know, the best AI tools are not trending yet, but I am already sharing them. Follow @lifewithleenor to get ahead of the curve.'
)
foreach ($paragraph in $voiceover) {
    $body.Add((New-Paragraph $paragraph '' $false '000000' 22 0 150 $false))
}

$body.Add((New-Paragraph 'Human Gate' 'Heading1' $true '000000' 30 260 90 $true))
$body.Add((New-Paragraph 'Before recording, a person must approve:' '' $true '000000' 21 0 90 $true))
$checks = @(
    'The exact shopping prompt.',
    'The four saved AI answers shown on screen.',
    'The real Findrix interface sequence.',
    'The issue and proposed fix used in the demonstration.',
    'The audit URL and availability.',
    'The promo code, if it is added to the final call to action.',
    'LeeNor''s final delivery and spoken length.'
)
foreach ($check in $checks) { $body.Add((New-Bullet $check)) }

$body.Add((New-Paragraph 'Evidence boundaries' 'Heading1' $true '000000' 30 260 90 $true))
$boundaries = @(
    'Do not claim that the four AI tools produced different recommendations unless the recorded test proves it.',
    'Every brand, product and source shown must come from the recorded test or the real Findrix interface.',
    'Keep product statements limited to capabilities supported by Findrix materials.',
    'Do not add LEENOR30 until the campaign owner confirms that the offer remains active.'
)
foreach ($boundary in $boundaries) { $body.Add((New-Bullet $boundary)) }

$documentXml = @"
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">
  <w:body>
    $($body -join "`r`n    ")
    $sectionProperties
  </w:body>
</w:document>
"@

Set-Content -LiteralPath $documentXmlPath -Value $documentXml -Encoding UTF8
if (Test-Path -LiteralPath $outputPath) { Remove-Item -LiteralPath $outputPath -Force }
[System.IO.Compression.ZipFile]::CreateFromDirectory($tempRoot, $outputPath)
Remove-Item -LiteralPath $tempRoot -Recurse -Force
Write-Output $outputPath
