# Ironworks

Dade's factory mod for Minecraft 1.21.1 (Fabric).

## For friends: how to play (normal Minecraft launcher)
1. Install Fabric: go to https://fabricmc.net/use, download the installer and run it.
   Pick Minecraft **1.21.1**, keep "Create profile" ticked, press Install.
2. Download Ironworks: https://raw.githubusercontent.com/Cr45h0v3rR1D3-DEF/ironworks-pack/main/mods/ironworks.jar
3. Put `ironworks.jar` in your `.minecraft\mods` folder.
   (Windows: press Win+R, type `%appdata%\.minecraft`, press Enter. Make a `mods` folder if there isn't one.)
4. Open the Minecraft Launcher, pick the **fabric-loader-1.21.1** profile next to the Play button, press Play.

That's it. Fabric API is already inside ironworks.jar, so you don't need anything else.

**Updates are automatic.** When Dade sends a new version, Ironworks downloads it by itself
and shows "Ironworks updated" on the title screen. Restart Minecraft to finish.
Don't want that? Set `auto_update=false` in `.minecraft\config\ironworks.properties`.

Crash? Send Dade the newest file in `.minecraft\crash-reports`.

## For Dade: sending an update
Build Ironworks, then in PowerShell:

    C:\Users\dadef\MCreatorWorkspaces\ironworks-pack\publish.ps1 "what changed"

This stamps the pack version into the published copy of the jar (`ironworks/build.properties`),
so friends' games know they are out of date. Jars from `build.ps1` have no stamp and never update themselves.
(The pack files also still work with Prism/packwiz.)
