# Ironworks pack

Auto-updating Prism pack for Dade's Ironworks mod (Minecraft 1.21.1, Fabric).
Every time a friend presses Play, Prism runs packwiz-installer, which reads
`pack.toml` from this repo and downloads whatever changed.

## For friends
1. Install Prism Launcher (prismlauncher.org) and sign in with your Minecraft account.
2. In Prism: Add Instance → Import → pick `Ironworks.zip` (Dade sends it).
3. Press Play. The first launch downloads the mods; later launches update them.

Crash? Send Dade the newest file in the instance's `minecraft/crash-reports` folder.

## For Dade: sending an update
Build Ironworks, then in PowerShell:

    C:\Users\dadef\MCreatorWorkspaces\ironworks-pack\publish.ps1 "what changed"
