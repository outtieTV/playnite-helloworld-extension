# HelloWorld.psm1
# Simple “Hello World” button in the More (⋮) menu

function GetMainMenuItems {
    param($getMainMenuItemsArgs)

    $menuItem = New-Object Playnite.SDK.Plugins.ScriptMainMenuItem
    $menuItem.Description = "Hello World"
    $menuItem.FunctionName = "Show-HelloWorld"
    return $menuItem
}

function Show-HelloWorld {
    param($scriptMainMenuItemActionArgs)

    # Use the Dialogs helper that Playnite provides via $PlayniteApi
    $PlayniteApi.Dialogs.ShowMessage("Hello World!", "Hello World")
}
