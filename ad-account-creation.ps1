#Joshua Case | Automated KidsTech Active Directory Account Creator | 4/20/2024

# Prompt the user for the number of students
$numberOfStudents = Read-Host "Enter the number of students"

# Loop through each student
for ($i = 1; $i -le $numberOfStudents; $i++) {
    # Prompt for first and last name
    $firstName = Read-Host "Enter student $i's first name"
    $lastName = Read-Host "Enter student $i's last name"

    $fullName = "$($firstName) $($lastName)"
    # Create the username by seperating first and last name with a dot
    $username = "$($firstName.ToLower()).$($lastName.ToLower())"

    # Add the user to Active Directory in the KidsTech group
    # Replace the following line with your actual Active Directory command
    # For example:
    dsadd user -upn $username "cn=$($fullName),ou=KidsTech,dc=domain,dc=here" -samid $username -disabled no -pwd "VeryStrongInitialPasswordHere" -mustchpwd yes -memberof "cn=KidsTech,ou=KidsTech,dc=domain,dc=here" -fn $firstName -ln $lastName
    Write-Host "User '$username' added to KidsTech group with password VeryStrongInitialPasswordHere"
}