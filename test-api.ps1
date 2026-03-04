# Test POST create role
Write-Host "=== Testing POST /api/v1/roles ===" -ForegroundColor Green
$body = @{
    id = "r4"
    name = "Moderator"
    description = "Người quản lý nội dung"
} | ConvertTo-Json

$response = Invoke-WebRequest -Uri "http://localhost:3000/api/v1/roles" -Method POST -ContentType "application/json" -Body $body -UseBasicParsing
Write-Host $response.Content
Write-Host ""

# Test POST create user
Write-Host "=== Testing POST /api/v1/users ===" -ForegroundColor Green
$userBody = @{
    username = "testuser"
    password = "password123"
    email = "testuser@gmail.com"
    fullName = "Test User"
    avatarUrl = "https://i.sstatic.net/l60Hf.png"
    status = $true
    role = @{
        id = "r1"
        name = "Quản trị viên"
        description = "Toàn quyền quản lý hệ thống"
    }
} | ConvertTo-Json

$userResponse = Invoke-WebRequest -Uri "http://localhost:3000/api/v1/users" -Method POST -ContentType "application/json" -Body $userBody -UseBasicParsing
Write-Host $userResponse.Content
Write-Host ""

# Test GET all roles
Write-Host "=== Testing GET /api/v1/roles ===" -ForegroundColor Green
$rolesResponse = Invoke-WebRequest -Uri "http://localhost:3000/api/v1/roles" -Method GET -UseBasicParsing
Write-Host $rolesResponse.Content
Write-Host ""

# Test GET users in role
Write-Host "=== Testing GET /api/v1/roles/r1/users ===" -ForegroundColor Green
$usersInRoleResponse = Invoke-WebRequest -Uri "http://localhost:3000/api/v1/roles/r1/users" -Method GET -UseBasicParsing
Write-Host $usersInRoleResponse.Content
