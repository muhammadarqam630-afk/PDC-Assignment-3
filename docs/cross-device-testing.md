# Cross-device testing

Run from the repository root using Windows PowerShell:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tests/run-cross-device.ps1 -Device multicore
```

Repeat with `niodev`, `native`, or `hybdev`. Run one device at a time. NIO and hybrid need a running MPJ daemon and a valid machines file; native needs MS-MPI and the deployed JNI DLL. The tests compile the Java applications and check the exact expected output lines, regardless of rank print order. The common helper bounds each launch to 120 seconds. A timed-out cluster job may require manual cleanup of its own MPI processes. Results are not recorded as passed until the runner actually succeeds. The existing multicore suite remains available for heap, arguments and invalid process counts.
