# Runtime limitations

- The localhost NIO and hybrid demonstrations use one physical computer; they do not establish performance on a multi-host cluster.
- Eclipse requires a workspace-local MPJ_HOME classpath variable as described in [the portability guide](eclipse-portability.md). The Windows environment variable is separate.
- Native execution requires a compatible x64 JDK, Microsoft MPI runtime and a compiled JNI DLL. Building also requires the SDK and C++ build tools. See [the rebuild guide](rebuild-native.md).
- The upstream native source is imported locally rather than distributed with this repository.
- Rank output may arrive in different orders. Gather output must retain rank order regardless of print order.
- PingPong requires exactly two ranks; ScatterGather requires exactly four ranks. Other counts are intentionally rejected.
- Correctness tests do not establish speedup or scalability. No performance improvement is claimed without measured benchmarks.
- The link checker covers simple relative inline Markdown links, not external URLs, reference-style links or heading anchors.
