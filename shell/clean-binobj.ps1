$targetDirectory = "C:\Users\PatrickJominetTechno\Development"


if (Test-Path $targetDirectory) {
    $foldersToDelete = Get-ChildItem -LiteralPath $targetDirectory -Recurse -Directory |
                       Where-Object { $_.Name -eq "bin" -or $_.Name -eq "obj" }

    foreach ($folder in $foldersToDelete) {
        Write-Host "Deleting $($folder.FullName) ..."
        Remove-Item -Path $folder.FullName -Recurse -Force
    }

    Write-Host "Deletion of bin and obj folders completed."
} else {
    Write-Host "Directory not found: $targetDirectory"
}

Write-Host "Press any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")




