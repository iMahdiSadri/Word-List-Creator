param (
	
	$inputPath
	
)

$outputPath = "$env:USERPROFILE\AppData\Roaming\Mahdi Sadri\Word List Creator\tempWords.txt"

$excludePath = "$env:USERPROFILE\AppData\Roaming\Mahdi Sadri\Word List Creator\ExcludedWords.txt"

if (!(Test-Path $excludePath)) {
    New-Item $excludePath -ItemType File
}

$wordsToExclude = Get-Content -Path $excludePath

Get-Content $inputPath |
ForEach-Object { $_ -replace '<i>|</i>', '' } |
ForEach-Object { $_ -replace '{\an8}', '' } |
ForEach-Object { $_ -replace ('[^a-zA-Z\s]','') } |
ForEach-Object { $_ -split " " } |
ForEach-Object { $_.Trim().ToLower() } |
Where-Object { $_ -ne "" } |
Select-Object -Unique |
ForEach-Object { $_.Substring(0,1).ToUpper() + $_.Substring(1) } |
Where-Object { $_ -notin $wordsToExclude } |
Out-File $outputPath

Get-Content $outputPath | Add-Content $excludePath