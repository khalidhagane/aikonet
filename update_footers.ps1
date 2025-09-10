# Service pages to update
$servicePages = @(
    "content-marketing.html",
    "app-development.html", 
    "search-engine-optimization.html",
    "web-development.html",
    "ppc-management.html",
    "social-media.html"
)

# Read the footer template from temp file
$newFooter = Get-Content "footer_template.txt" -Raw -Encoding UTF8

# Process each service page
foreach ($page in $servicePages) {
    Write-Host "Processing footer in $page..."
    
    # Read the file content
    $content = Get-Content $page -Raw -Encoding UTF8
    
    # Find footer start and end using regex
    $footerPattern = '(<footer[^>]*>.*?</footer>)'
    
    if ($content -match $footerPattern) {
        # Replace the footer
        $updatedContent = $content -replace $footerPattern, $newFooter
        
        # Write back to file
        $updatedContent | Out-File -FilePath $page -Encoding UTF8 -NoNewline
        Write-Host "Footer updated in $page"
    } else {
        Write-Host "Footer not found in $page"
    }
}

Write-Host "Footer updates completed!"
