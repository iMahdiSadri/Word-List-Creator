# Word List Creator

A PowerShell tool that extracts clean, unique words from text files (such as subtitles) for language learning.

## Features

- Extracts unique words from text files
- Removes HTML/SRT formatting tags
- Filters out excluded words
- Creates timestamped output files
- Capitalizes first letter of words

## Scripts

### `listCreator.ps1`
Creates a word list in the same directory as the input file.

### `listCreatorToDesktop.ps1`
Same as `listCreator.ps1`, but saves the output to Desktop.

### `excluder.ps1`
Adds extracted words to the exclusion list for future runs.

## Usage

```powershell
# Create word list next to input file
.\listCreator.ps1 -inputPath "path\to\file.txt"

# Create word list on Desktop
.\listCreatorToDesktop.ps1 -inputPath "path\to\file.txt"

# Add words to exclusion list
.\excluder.ps1 -inputPath "path\to\file.txt"
```

## Output

The tool processes text by:
1. Removing HTML tags (`<i>`, `</i>`)
2. Removing SRT tags (`{\an8}`)
3. Keeping only letters (a-zA-Z)
4. Converting to lowercase, then capitalizing first letter
5. Removing duplicates
6. Filtering out excluded words from `ExcludedWords.txt`

Output filename format: `YYYY-MM-DD_HH-mm-ss-OriginalFileName.txt`

## Exclusion List

Excluded words are stored in:
```
%USERPROFILE%\AppData\Roaming\Mahdi Sadri\Word List Creator\ExcludedWords.txt
```
