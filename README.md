<div align="center">
  <br>
  <a href="https://discord.gg/gw8PcRF3Jr"><img src="https://github.com/rooootdev/lara/blob/main/lara.png?raw=true" alt="JESSI Logo" width="200"></a>
  <br>
  <h1>LARA</h1>

  <p>A customization toolbox that utilizes <a href="https://github.com/Revealer-team/Terminus">Terminus</a>. iOS 27.0 - iOS 27.2.1 on supported device/build pairs.</p>
  <p>star this repo please :P</p>
</div>

<p align="center">
  <a href="https://discord.gg/gw8PcRF3Jr">
    <img src="https://img.shields.io/badge/Discord-Join%20Server-7289DA.svg" alt="Discord">
  </a>
  <a href="https://github.com/rooootdev/lara/stargazers">
    <img src="https://img.shields.io/github/stars/rooootdev/lara?style=social" alt="GitHub stars">
  </a>
  <a href="https://github.com/rooootdev/lara/issues">
    <img src="https://img.shields.io/github/issues/rooootdev/lara" alt="GitHub issues">
  </a>
  <a href="https://github.com/rooootdev/lara/releases">
    <img src="https://img.shields.io/github/v/release/rooootdev/lara" alt="Release">
  </a>
  <a href="https://github.com/rooootdev/lara/actions">
    <img src="https://img.shields.io/github/actions/workflow/status/rooootdev/lara/build.yml?branch=main&style=flat&logo=github" alt="GitHub Actions">
  </a>
</p>

<p align="center">
  <a href="#support">support</a> •
  <a href="#features">features</a> •
  <a href="#known-issues">known issues</a> •
  <a href="#tips">tips</a> •
  <a href="#credits">credits</a>
</p>

## Support

Support is tied to an exact device and OS build pair, not an iOS version alone (Terminus profiles are authoritative).

| iOS Version | Support Status |
| - | - |
| iOS 27.0 - iOS 27.2.1 | Supported on Terminus device/build profiles |
| iOS 27.3 beta 1 (`24C5037i`) and later | Not Supported (patched) |
| iOS 26.x and earlier | Not Supported |

Terminus has been tested on these device/build pairs:

| Device | iOS Version | Build |
| - | - | - |
| iPad mini (A17 Pro, `iPad16,1`) | 27.2.1 | `24B156` |
| iPhone 11 (`iPhone12,1`) | 27.2.1 | `24B156` |
| iPhone 11 Pro (`iPhone12,3`) | 27.2.1 | `24B156` |
| iPhone SE (2nd generation, `iPhone12,8`) | 27.0.1 / 27.2.1 | `24A446` / `24B156` |
| iPhone 18 Pro (`iPhone19,2`) | 27.0.1 | `24A446` |
| iPhone Duo (`iPhone19,4`) | 27.1 | `24A94425` |

Important Notes:
- Known offsets are for the supported iOS 27 builds. If needed, you can override individual offsets in lara settings under `Modify Offsets`.
- Issues involving lara on unsupported devices or builds will be closed immediately.

## Releases
<p align="center">
  <h3>Latest Stable</h3>
  <a href="https://celloserenity.github.io/altdirect/?url=https://raw.githubusercontent.com/rooootdev/lara/refs/heads/main/source.json" target="_blank">
    <img src="https://github.com/CelloSerenity/altdirect/blob/main/assets/png/AltSource_Blue.png?raw=true" alt="Add AltSource" width="200">
  </a>
  <a href="https://github.com/rooootdev/lara/releases/download/0.2/lara_v0.2.ipa" target="_blank">
    <img src="https://github.com/CelloSerenity/altdirect/blob/main/assets/png/Download_White.png?raw=true" alt="Download .ipa" width="200">
  </a>

  <h3>Latest Nightly</h3>
  <a href="https://celloserenity.github.io/altdirect/?url=https://raw.githubusercontent.com/rooootdev/lara/refs/heads/main/source_nightly.json" target="_blank">
    <img src="https://github.com/CelloSerenity/altdirect/blob/main/assets/png/AltSource_Blue.png?raw=true" alt="Add AltSource" width="200">
  </a>
  <a href="https://github.com/rooootdev/lara/releases/download/nightly/lara.ipa" target="_blank">
    <img src="https://github.com/CelloSerenity/altdirect/blob/main/assets/png/Download_White.png?raw=true" alt="Download .ipa" width="200">
  </a>
</p>

## Features
### Implemented
- Font Overwrite
- Custom Overwrite
- Card Overwrite
- File Manager (Full Disk r/w)
- MobileGestalt Editor
- 3 App Bypass
- DirtyZero 2
- 5 App Dock
- Status Bar Tweaks
- Hide labels
- Upside Down
- Floating Dock (Broken)
- Grid App Switcher
- Performance HUD
- JIT Enabler (only for apps with `get-task-allow`)
- OTA Update Disabler
- Screen Time Disabler 
- App Decrypt


### Coming Soon
- FTP Server

## Known Issues
- only exact device/build profiles supported by Terminus work
- the kernel may panic when lara is closed from the app switcher.
- dirtyzero does not work.
- apps don't detect JIT enabled however they are enabled.
- remotecall is super bugged and may not work properly.

### Fixes
**kernelcache download fix (manual fallback):**

1. Download the IPSW tool for your device [here](https://github.com/blacktop/ipsw/releases/tag/v3.1.671).
2. Extract the archive.
3. Open Terminal.
4. Navigate to the extracted folder:
   ```sh
   cd /path/to/ipsw_3.1.671_something_something/
   ```
5. Extract the kernel:
   ```sh
   ./ipsw extract --kernel [drag your ipsw here]
   ```
6. Get the kernelcache file.
7. Transfer the kernelcache to your iPhone.
8. In the Files app:
   - Go to "On My iPhone" > "lara"
   - Place the kernelcache file there.
9. Rename the file to `kernelcache` (without extension).

## Tips
- deleting and redownloading kernelcache is known to fix many issues. do this before asking me for support.
- closing and reopening the app can fix font change issues.
- respringing is needed to apply springboard changes such as font changes.

## Credits
- Revealer team (0xjohnny, @ecc521) for the Terminus kernel exploit and KASLR resolver
- opa334 for ChOma and XPF
- AppInstaller iOS for help with offsets
- AlfieCG for libgrabkernel2
- 0xjohnny for the OTA Update blocker implementation 
- Everyone who contributed! (Visible <a href="https://github.com/rooootdev/lara/graphs/contributors">Here</a>)

<br> 
<div align="center">a beautiful kexploit ❤️</div>
