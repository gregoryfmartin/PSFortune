#==============================================================================
# GET-FORTUNE
#
# WRITTEN BY GREGORY F MARTIN (NOT GARY)
#
# MIMICS THE UNIX 'FORTUNE' COMMAND BY DISPLAYING A RANDOM QUOTE. QUOTES ARE
# POLLED FROM THE FORTUNEDATA.TXT FILE IN THE PRIVATE DIRECTORY.
#==============================================================================

Set-StrictMode -Version Latest

Function Get-Fortune {
    Param (
        [ValidateSet('Sane', 'Insane', 'StarTrek', 'Zippy')]
        [String]$Category = 'Sane'
    )

    Process {
        [String[]]$Quotes = @()

        Switch($Category) {
            'Sane'     { $Quotes = Get-Content -Path $PSScriptRoot\..\Private\FortuneData.txt -Delimiter '++';         Break }

            'Insane'   { $Quotes = Get-Content -Path $PSScriptRoot\..\Private\FortuneData2.txt -Delimiter '++';        Break }

            'StarTrek' { $Quotes = Get-Content -Path $PSScriptRoot\..\Private\FortuneDataStarTrek.txt -Delimiter '++'; Break }

            'Zippy'    { $Quotes = Get-Content -Path $PSScriptRoot\..\Private\FortuneDataZippy.txt -Delimiter '++';    Break }

            Default    { $Quotes = Get-Content -Path $PSScriptRoot\..\Private\FortuneData.txt -Delimiter '++';         Break }
        }

        $Quotes[(Get-Random -Maximum $Quotes.Count)]
    }
}
