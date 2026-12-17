Connect-MgGraph -Scopes `
  "DeviceManagementApps.Read.All",
  "DeviceManagementManagedDevices.Read.All"

$response = Invoke-MgGraphRequest `
  -Method GET `
  -Uri "https://graph.microsoft.com/v1.0/deviceAppManagement/mobileApps"

if ($response.value.Count -eq 0) {
    Write-Host "V tenantu nejsou zadne aplikace."
}
else {
    $response.value |
        Select-Object id, displayName, publisher |
        Format-Table -AutoSize
}