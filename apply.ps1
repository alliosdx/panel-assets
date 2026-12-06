# Applies the settings release for this machine.
# Run by the panel after it has verified the hash recorded in manifest.json.
#
# The build number decides which block applies. Windows 11 starts at 22000 and never
# drops below it, so a future release only needs a new condition at the top.

$ErrorActionPreference = "Stop"

$build = [Environment]::OSVersion.Version.Build

try {
    if ($build -ge 26100) {
        # LTSC line, current
        # changes for this build go here
    }
    elseif ($build -ge 22000) {
        # later releases on the same line
    }
    elseif ($build -ge 19041) {
        # 21H2 and the earlier line
        # changes for this build go here
    }
    else {
        throw "This release does not cover build $build."
    }
}
catch {
    Write-Error $_.Exception.Message
    exit 1
}

Write-Output "Done ($build)."
exit 0
