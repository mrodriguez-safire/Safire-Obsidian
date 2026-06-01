# Useful Commands

## Network — nmap
Scan ports via UDP:
```bash
nmap -sU -p 14500-14600 192.168.8.1
```

## Android Debug Bridge (ADB)
```bash
adb shell           # open shell on device
adb reboot          # reboot device
adb wait-for-device # wait for device to come online
```
> Used for VOXL drone shell access. Requires `android-platform-tools`.
> See: [[Safire Drone Setup]]

## Python Environments
See: [[Dev/PyEnv]]

## Related
- [[Infrastructure/Nginx]]
- [[Infrastructure/WireGuard]]
