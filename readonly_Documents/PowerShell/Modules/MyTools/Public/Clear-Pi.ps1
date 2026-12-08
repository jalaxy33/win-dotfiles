function Clear-Pi
{
  <#
    .SYNOPSIS
    Removes everything in the pi home that pi-clear.json does not keep.
    .DESCRIPTION
    Wrapper around "$HOME\.pi\bin\pi-clear". That script owns the keep rules:
    its built-in critical paths plus "$HOME\.pi\pi-clear.json" (keep,
    packageDirs). Reimplementing the list here is what let this function drift
    out of sync, so it now only forwards.

    Prompts before deleting when the terminal is interactive. There is no
    -WhatIf/-Confirm here: pi-clear has its own flags and they are more precise
    (--dry-run lists sizes, -y skips the prompt).
    .PARAMETER Arguments
    Forwarded unchanged to pi-clear. See "pi-clear --help":
    --dry-run, --all, -y/--yes, --pi-dir DIR.
    .EXAMPLE
    Clear-Pi --dry-run
    .EXAMPLE
    Clear-Pi --all -y
    .EXAMPLE
    Clear-Pi --pi-dir "$HOME\.pi.bak" --dry-run
  #>
  [CmdletBinding(PositionalBinding = $false)]
  param(
    [Parameter(ValueFromRemainingArguments)]
    [string[]]$Arguments
  )

  # Resolved through $HOME rather than the module: the script lives with the
  # config it cleans, and PI_DIR can point pi-clear at another directory.
  $script = Join-Path $HOME '.pi\bin\pi-clear'
  if (-not (Test-Path -LiteralPath $script -PathType Leaf))
  {
    Write-Error "pi-clear not found: $script"
    return
  }

  & node $script @Arguments
}
