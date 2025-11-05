#Joshua Case | Automated KidsTech Active Directory Account CSV Importer | 6/8/2024

Import-Module ActiveDirectory

$filepath = Import-Csv -Path \\YOUR PATH HERE\Desktop\names.csv

Write-Host "Continue only if you have saved the csv file you wish to import on the Desktop: names.csv"

Write-Host -NoNewLine "`n`nPress any key to continue...";
$null = $Host.UI.RawUI.ReadKey('NoEcho,IncludeKeyDown');

foreach ($user in ($filepath)) {
    $fullName = $User.'firstname' + " " + $User.'lastname'
    $firstName = $User.'firstname'
    $lastName = $User.'lastname'
    $username = $User.'username'

    dsadd user -upn $username "cn=$($fullName),ou=KidsTech,dc=domain,dc=here" -samid $username -disabled no -pwd "VeryStrongInitialPasswordHere" -mustchpwd yes -memberof "cn=KidsTech,ou=KidsTech,dc=domain,dc=here" -fn $firstName -ln $lastName
}