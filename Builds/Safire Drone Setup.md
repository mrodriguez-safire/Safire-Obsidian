# Drone Setup — VOXL / Modal

> See also: [[Drone Build]] for hardware/parts list

## Platform
- **Modal** — the company behind the drone
- **VOXL** — the autopilot hardware (Blue UAS Framework 2.0)
- The drone runs a distribution of Android Linux

## Shell Access (macOS)
```bash
brew install --cask android-platform-tools
adb shell
```

## Video Streaming Setup

1. **Configure cameras**
   `voxl-configure-cameras`

2. **Restart camera server**
   `sudo systemctl restart voxl-camera-server`

3. **Check services** (look for voxl-camera-server enabled AND running)
   `voxl-inspect-services`

4. **Configure voxl-streamer**
   `vim /etc/modalai/voxl-streamer.conf`
   Make sure `input-pipe` points to an existing pipe.
   Use `voxl-inspect-cam -a` to view all available pipes.

```json
{
  "input-pipe": "tracking_front_misp_encoded",
  "bitrate": 1000000,
  "rotation": 0,
  "decimator": 1,
  "encoder": "h264",
  "port": 8900
}
```

5. **Restart streamer**
   `sudo systemctl restart voxl-streamer`

6. **Verify** — look for `Found Pipe` in output:
   `sudo systemctl status voxl-streamer`

Stream available at: `rtsp://127.0.0.1:8900/live`

## Learning Resources
- [Voxl Flight Docs](https://docs.modalai.com/voxl-wifi-setup/)
- [MAVLink Protocol](https://mavlink.io/en/)

## Related
- [[Dev/Useful Commands]]
- [[Drone Build]]
