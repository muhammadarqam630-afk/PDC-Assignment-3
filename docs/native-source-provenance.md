# Native source provenance

The JNI wrapper inputs originate from the MPJ Express 0.44 distribution, not from original student authorship. Obtain the distribution separately and retain its license notices. Redistribution terms have not been verified for this repository.

Run `powershell -NoProfile -File scripts/import-native-source.ps1` to populate `native/source` from MPJ_HOME. The importer checks all 14 required inputs and refuses to overwrite differing local files. Run `scripts/check-native-env.ps1` using PowerShell to verify prerequisites, then build Release x64 in Visual Studio. Run `scripts/deploy-native.ps1` using PowerShell to deploy the DLL and verify its checksum. See native-mpi-build.md for the manual procedure.