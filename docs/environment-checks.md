# Environment checks

Run these commands from the repository root in Windows PowerShell:

```powershell
powershell -NoProfile -File scripts/check-java-env.ps1
powershell -NoProfile -File scripts/check-project.ps1
powershell -NoProfile -File scripts/check-cluster.ps1
powershell -NoProfile -File scripts/check-native-env.ps1
```

The Java check verifies installation files and warns about PATH differences. The project check verifies source class names and a nonempty machine list. The cluster check reports daemon status and the default listening port without starting or stopping services. A different configured daemon port may require manual inspection. The native check verifies JNI and Microsoft MPI prerequisites. These checks do not establish that MPI communication works; run the regression tests separately.