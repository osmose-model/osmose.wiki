# _orphan-wiki-pages-v4.ps1
# Identify orphan pages in a GitHub wiki repository.
#
# Run from the root of the wiki repository:
#   powershell -ExecutionPolicy Bypass -File .\_orphan-wiki-pages-v4.ps1
#
# Output:
#   _orphan.md
#
# Definition:
#   An orphan page is a Markdown wiki page that exists in the repository but is not
#   linked from any other Markdown file.
#
# Behaviour:
#   1. The output file is _orphan.md.
#   2. _orphan.md is excluded as a source of links, if it exists.
#   3. _lore.md is never listed as an orphan page.
#   4. Files whose names start with "_" are used as link sources, but are not
#      reported as orphan candidates, except _orphan.md which is excluded as a
#      source to avoid self-maintaining the orphan report.
#   5. Each orphan is printed as a standard Markdown link:
#        [file.md](https://github.com/osmose-model/osmose/wiki/file)
#      This avoids GitHub Wiki rendering [[file.md|file]] as a broken media/file link.

$ErrorActionPreference = "Stop"

$root = Get-Location
$outputFile = Join-Path $root "_orphan.md"
$wikiBaseUrl = "https://github.com/osmose-model/osmose/wiki"

# Files that should never be reported as orphan pages.
# They may still be scanned as sources of links unless excluded separately.
$excludedCandidateFiles = @(
    "_lore.md"
)

# Files that should not be scanned as sources of links.
$excludedSourceFiles = @(
    "_orphan.md"
)

function ConvertTo-WikiSlug {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Value
    )

    $slug = $Value.Trim()

    if ([string]::IsNullOrWhiteSpace($slug)) {
        return $null
    }

    # Remove simple wrappers.
    $slug = $slug.Trim("<", ">", '"', "'", " ")

    if ([string]::IsNullOrWhiteSpace($slug)) {
        return $null
    }

    # Ignore same-page anchors and non-page protocols.
    if ($slug -match "^#") {
        return $null
    }

    if ($slug -match "^(mailto|tel|javascript):") {
        return $null
    }

    # Decode URL-encoded characters when possible.
    try {
        $slug = [System.Uri]::UnescapeDataString($slug)
    } catch {
        # Keep original string if decoding fails.
    }

    # Only accept external URLs if they are GitHub wiki URLs.
    if ($slug -match "^https?://") {
        if ($slug -match "github\.com/[^/]+/[^/]+/wiki/(.+)$") {
            $slug = $Matches[1]
        } else {
            return $null
        }
    }

    # Remove query strings and anchors.
    $slug = ($slug -split "#", 2)[0]
    $slug = ($slug -split "\?", 2)[0]

    if ([string]::IsNullOrWhiteSpace($slug)) {
        return $null
    }

    # Normalise slashes.
    $slug = $slug -replace "\\", "/"
    $slug = $slug.Trim("/")

    # If the target still contains a wiki path, keep only the page part.
    if ($slug -match "/wiki/(.+)$") {
        $slug = $Matches[1]
    }

    # Keep only the final path component for relative paths.
    if ($slug -match "/") {
        $slug = ($slug -split "/")[-1]
    }

    # Ignore obvious non-page assets.
    if ($slug -match "\.(png|jpg|jpeg|gif|svg|webp|pdf|zip|csv|nc|r|R|txt|docx|pptx|xlsx|html?)$") {
        return $null
    }

    # Remove .md extension when present.
    if ($slug.EndsWith(".md")) {
        $slug = $slug.Substring(0, $slug.Length - 3)
    }

    # GitHub wiki page names commonly normalise spaces to hyphens in URLs.
    $slug = $slug -replace "\s+", "-"

    if ([string]::IsNullOrWhiteSpace($slug)) {
        return $null
    }

    return $slug
}

function ConvertFrom-MarkdownTarget {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Target
    )

    $targetClean = $Target.Trim()

    # Markdown allows <target with spaces>. Keep the content inside angle brackets.
    if ($targetClean -match "^<([^>]+)>") {
        return $Matches[1]
    }

    # Remove optional title after the target, e.g. [x](Page "title").
    return ($targetClean -split "\s+", 2)[0]
}

function Get-WikiSlugFromFile {
    param(
        [Parameter(Mandatory = $true)]
        [System.IO.FileInfo]$File
    )

    return [System.IO.Path]::GetFileNameWithoutExtension($File.Name)
}

function Add-LinkTarget {
    param(
        [AllowEmptyCollection()]
        [System.Collections.Generic.HashSet[string]]$Set,

        [Parameter(Mandatory = $true)]
        [AllowEmptyString()]
        [string]$RawTarget
    )

    if ($null -eq $Set) {
        return
    }

    $slug = ConvertTo-WikiSlug -Value $RawTarget

    if ($null -ne $slug) {
        [void]$Set.Add($slug)
    }
}

function ConvertTo-MarkdownLink {
    param(
        [Parameter(Mandatory = $true)]
        [string]$DisplayText,

        [Parameter(Mandatory = $true)]
        [string]$Slug
    )

    # Escape only the URL path segment. This keeps Unicode page names safe in URLs.
    $encodedSlug = [System.Uri]::EscapeDataString($Slug)
    $url = "$wikiBaseUrl/$encodedSlug"

    # Escape square brackets in display text to avoid breaking Markdown.
    $safeDisplay = $DisplayText -replace "\[", "\[" -replace "\]", "\]"

    return "[$safeDisplay]($url)"
}

# Collect Markdown files.
# IMPORTANT: _orphan.md is excluded as a source of links.
$markdownFiles = Get-ChildItem -Path $root -Filter "*.md" -File -Recurse |
    Where-Object {
        $_.FullName -notmatch "\\\.git\\" -and
        $_.Name -notin $excludedSourceFiles
    }

$pageSlugs = @{}
$candidateSlugs = New-Object "System.Collections.Generic.HashSet[string]"

foreach ($file in $markdownFiles) {
    $slug = Get-WikiSlugFromFile -File $file
    $pageSlugs[$slug] = $file

    # Special GitHub wiki files, such as _Sidebar.md and _lore.md, are sources
    # but not orphan candidates.
    if (
        -not $file.Name.StartsWith("_") -and
        $file.Name -notin $excludedCandidateFiles
    ) {
        [void]$candidateSlugs.Add($slug)
    }
}

$incoming = @{}
foreach ($slug in $candidateSlugs) {
    $incoming[$slug] = New-Object "System.Collections.Generic.HashSet[string]"
}

foreach ($file in $markdownFiles) {
    $sourceSlug = Get-WikiSlugFromFile -File $file
    $content = Get-Content -LiteralPath $file.FullName -Raw -Encoding UTF8
    $targets = New-Object "System.Collections.Generic.HashSet[string]"

    # Standard Markdown links and images: [text](target), ![alt](target)
    $markdownLinkMatches = [regex]::Matches($content, '!\[[^\]]*\]\(([^)]+)\)|\[[^\]]+\]\(([^)]+)\)')
    foreach ($match in $markdownLinkMatches) {
        $raw = $match.Groups[1].Value
        if ([string]::IsNullOrWhiteSpace($raw)) {
            $raw = $match.Groups[2].Value
        }
        if (-not [string]::IsNullOrWhiteSpace($raw)) {
            $target = ConvertFrom-MarkdownTarget -Target $raw
            Add-LinkTarget -Set $targets -RawTarget $target
        }
    }

    # Reference-style link definitions: [id]: target
    $referenceMatches = [regex]::Matches($content, '(?m)^\s*\[[^\]]+\]:\s*(\S+)')
    foreach ($match in $referenceMatches) {
        Add-LinkTarget -Set $targets -RawTarget $match.Groups[1].Value
    }

    # GitHub wiki links: [[Page]] or [[Display text|Actual Page]]
    # User convention: first field = display text, second field = actual page name.
    $wikiLinkMatches = [regex]::Matches($content, '\[\[([^\]]+)\]\]')
    foreach ($match in $wikiLinkMatches) {
        $inside = $match.Groups[1].Value
        $parts = $inside -split '\|', 2

        if ($parts.Count -eq 2) {
            Add-LinkTarget -Set $targets -RawTarget $parts[1]
        } else {
            Add-LinkTarget -Set $targets -RawTarget $parts[0]
        }
    }

    # HTML href links.
    $hrefMatches = [regex]::Matches($content, 'href\s*=\s*["'']([^"'']+)["'']', [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
    foreach ($match in $hrefMatches) {
        Add-LinkTarget -Set $targets -RawTarget $match.Groups[1].Value
    }

    foreach ($targetSlug in $targets) {
        if ($candidateSlugs.Contains($targetSlug) -and $targetSlug -ne $sourceSlug) {
            [void]$incoming[$targetSlug].Add($sourceSlug)
        }
    }
}

$orphans = @()
foreach ($slug in ($candidateSlugs | Sort-Object)) {
    if ($incoming[$slug].Count -eq 0) {
        $file = $pageSlugs[$slug]
        $orphans += [PSCustomObject]@{
            Slug = $slug
            File = $file.Name
        }
    }
}

$lines = New-Object "System.Collections.Generic.List[string]"
$lines.Add("# Orphan wiki pages")
$lines.Add("")
$lines.Add("Generated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')")
$lines.Add("")
$lines.Add("Definition: Markdown wiki pages that exist but are not linked from any other Markdown file.")
$lines.Add("")
$lines.Add("Special files starting with `_` are used as link sources but are not checked as orphan candidates.")
$lines.Add("The `_orphan.md` file is excluded as a link source.")
$lines.Add("The `_lore.md` file is never listed as an orphan page.")
$lines.Add("Self-links are ignored.")
$lines.Add("")
$lines.Add("## Summary")
$lines.Add("")
$lines.Add("- Markdown files scanned: $($markdownFiles.Count)")
$lines.Add("- Candidate pages checked: $($candidateSlugs.Count)")
$lines.Add("- Orphan pages found: $($orphans.Count)")
$lines.Add("")
$lines.Add("## Orphan pages")
$lines.Add("")

if ($orphans.Count -eq 0) {
    $lines.Add("No orphan pages found.")
} else {
    foreach ($orphan in $orphans) {
        $link = ConvertTo-MarkdownLink -DisplayText $orphan.File -Slug $orphan.Slug
        $lines.Add("- $link")
    }
}

Set-Content -LiteralPath $outputFile -Value $lines -Encoding UTF8

Write-Host ""
Write-Host "Orphan page report written to: $outputFile" -ForegroundColor Cyan
Write-Host "Orphan pages found: $($orphans.Count)" -ForegroundColor Cyan
Write-Host ""
