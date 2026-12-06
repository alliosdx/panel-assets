$ErrorActionPreference = "Stop"

$b = [Environment]::OSVersion.Version.Build

try {
    if ($b -ge 26100) {
    }
    elseif ($b -ge 22000) {
    }
    elseif ($b -ge 19041) {
    }
    else {
        exit 1
    }
}
catch {
    exit 1
}

exit 0
