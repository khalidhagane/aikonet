# Service pages to update
$servicePages = @(
    "content-marketing.html",
    "app-development.html", 
    "search-engine-optimization.html",
    "web-development.html",
    "ppc-management.html",
    "social-media.html"
)

# Read the header template from temp file
$newHeader = Get-Content "temp_header.txt" -Raw -Encoding UTF8

# Process each service page
foreach ($page in $servicePages) {
    Write-Host "Processing $page..."
    
    # Read the file content
    $content = Get-Content $page -Raw -Encoding UTF8
    
    # Find header start and end using regex
    $headerPattern = '(<header[^>]*>.*?</header>)'
    
    if ($content -match $headerPattern) {
        # Replace the header
        $updatedContent = $content -replace $headerPattern, $newHeader
        
        # Write back to file
        $updatedContent | Out-File -FilePath $page -Encoding UTF8 -NoNewline
        Write-Host "Header updated in $page"
    } else {
        Write-Host "Header not found in $page"
    }
}

Write-Host "Header updates completed!"
