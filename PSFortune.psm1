#==============================================================================
# PSFORTUNE
#
# WRITTEN BY GREGORY F MARTIN (NOT GARY)
#
# MIMICS THE UNIX 'FORTUNE' COMMAND BY DISPLAYING A RANDOM QUOTE.
#==============================================================================

Set-StrictMode -Version Latest

. $PSScriptRoot\Public\Get-Fortune.ps1

Export-ModuleMember -Function Get-Fortune
