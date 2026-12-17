$response = Invoke-MgGraphRequest `
  -Method GET `
  -Uri "https://graph.microsoft.com/beta/deviceAppManagement/mobileApps"

$response.value |
    Where-Object {
        $_.'@odata.type' -match 'win'
    } |
    Select-Object `
        id,
        displayName,
        publisher,
        @{Name="Type"; Expression={ $_.'@odata.type' }},
        isAssigned |
    Format-Table -AutoSize

    $app = $response.value |
    Where-Object {
        $_.'@odata.type' -eq '#microsoft.graph.winGetApp'
    } |
    Select-Object -First 1
    $app | Format-List *

$assignments = Invoke-MgGraphRequest `
    -Method GET `
    -Uri "https://graph.microsoft.com/beta/deviceAppManagement/mobileApps/$($app.id)/assignments"

$assignments.value |
    Select-Object id, intent, target |
    Format-List