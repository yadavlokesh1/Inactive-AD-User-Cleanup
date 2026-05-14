Import-Module ActiveDirectory

$daysInactive = 90
$outputPath = "$env:USERPROFILE\Desktop\Inactive_AD_Users_Report.csv"

$inactiveUsers = Get-ADUser -Filter {Enabled -eq $true} -Properties LastLogonDate |
Where-Object {
    $_.LastLogonDate -and
    $_.LastLogonDate -lt (Get-Date).AddDays(-$daysInactive)
}

$inactiveUsers | Select-Object Name,
SamAccountName,
LastLogonDate |
Export-Csv -Path $outputPath -NoTypeInformation

Write-Host "Inactive user report exported to $outputPath"
