#Joshua Case | Automated KidsTech Active Directory Account Initial Password Nuke | 9/9/2024
Import-Module ActiveDirectory

# Define the OU and the new password
$ou = "OU=KidsTech,DC=domain,DC=here"
$newPassword = "VeryStrongInitialPasswordHere"

# Get all users in the specified OU
$users = Get-ADUser -Filter * -SearchBase $ou

# Loop through each user and reset their password
foreach ($user in $users) {
    Set-ADAccountPassword -Identity $user -NewPassword (ConvertTo-SecureString -AsPlainText $newPassword -Force) -Reset
    Write-Host "Password for user $($user.SamAccountName) has been reset to $newPassword"
}