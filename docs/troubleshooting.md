# Troubleshooting

Run the utilities from the repository root using Windows PowerShell.

## Debugger connection

Run `scripts/check-debug-ports.ps1` to inspect ports 8000, 8002, 8004 and 8006. A listener is expected while a debug JVM waits for attachment. A stale listener may indicate an earlier session is still running. Identify the owning process before closing anything; do not terminate unrelated processes.

## Native DLL mismatch

Run `scripts/verify-native-integrity.ps1` to compare the built and deployed DLLs. If they differ, review the build output and use the existing deployment utility. Matching hashes establish file equality, not correctness; run native regression tests afterward.

## Submission synchronization

Run `scripts/check-submission.ps1` after pushing. It fetches the remote references, checks the branch and compares commit IDs without merging or modifying source files. Review total and non-merge history separately. A clean synchronized branch does not establish that every assignment requirement has been met.

## Test runner failure

If compilation is reported as failed with an empty exit code, first run `scripts/compile-java.bat` directly and inspect its exit code. The regression runner was corrected to handle process exit codes explicitly in commit a473622.
