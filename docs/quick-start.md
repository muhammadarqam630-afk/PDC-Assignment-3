# Quick start

Use Windows CMD from the repository root with Java 17 and MPJ Express 0.44 installed. Set JAVA_HOME and MPJ_HOME and add the appropriate bin directories to PATH. See [software setup](software-setup.md).

    scripts\compile-java.bat
    scripts\run-pingpong.bat multicore
    scripts\run-scatter-gather.bat multicore
    powershell -NoProfile -ExecutionPolicy Bypass -File tests\run-all.ps1

Ping-Pong should finish at 10 on both ranks. Scatter/Gather should return the even integers from 2 through 32 in order. For native execution, follow [native rebuild instructions](rebuild-native.md) first. For NIO and hybrid, follow [cluster setup](cluster-setup.md).
