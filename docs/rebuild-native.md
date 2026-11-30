# Rebuilding the native MPI wrapper

Install Java 17, MPJ Express 0.44, Microsoft MPI runtime and SDK, and Visual Studio with the C++ desktop workload. Configure JAVA_HOME, MPJ_HOME, MSMPI_INC and MSMPI_LIB64. From the repository root, run:

```powershell
powershell -NoProfile -File scripts/build-native.ps1
powershell -NoProfile -File scripts/deploy-native.ps1
scripts\compile-java.bat
powershell -NoProfile -File tests/run-cross-device.ps1 -Device native
```

The build imports the upstream native source locally and invokes MSBuild for Release x64. The DLL checksum identifies the generated artifact; different compiler versions can produce different hashes. Deployment is a separate operation and backs up an existing differing DLL. The imported source is excluded from Git; retain upstream notices. The existing Visual Studio project may contain absolute paths from the original C:\PDC-Assignment-3 installation. Review include directories and source references if building elsewhere. Compilation warnings are not proof of runtime correctness; run the native regression tests after deployment.