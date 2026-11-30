\# MPJ Express Debugging



\## Debug Port Configuration



A debugging port allows an external debugger to communicate with a Java Virtual Machine through a network socket.



Port 8000 was selected for multicore debugging.



The existing MPJ application configuration was updated with the following debugging parameter:



`-debug 8000`



\### Runtime Output



```

MPJ Express (0.44) is started in the multicore configuration

Listening for transport dt\_socket at address: 8000

```



This output confirmed that the Java Virtual Machine had opened a debugging socket and was ready to accept a debugger connection.



The application could subsequently be inspected through Eclipse by attaching a debugger to localhost on port 8000.
## Breakpoint Configuration

A breakpoint temporarily suspends program execution at a selected source code statement.

A breakpoint was placed on line 16 of HelloMPJ.java.

```java
int result = doubleValue(value);
```

### Procedure

1. Open HelloMPJ.java in Eclipse.
2. Locate line 16.
3. Double-click the left editor margin beside the line number.
4. Verify that the breakpoint marker appears.
5. Launch the MPJ application with debugging enabled.
6. Attach the debugger to the running application.

The breakpoint allows the programmer to inspect the MPI rank, communicator size and local value before the multiplication operation is completed.

This helps verify the independent calculations performed by the participating MPI ranks.



## Local Application Debugging

HelloMPJ was launched from Eclipse with debugging enabled on port 8000. A Remote Java Application configuration attached to localhost using Standard (Socket Attach). Several MPI rank threads stopped at line 16. Selecting a suspended HelloMPJ.main stack frame exposed its variables in the Debug Perspective.


## Individual MPI Rank Inspection

The selected Thread [1] displayed rank = 3, size = 4 and value = 13. Its expected result was 26. Java thread names therefore should not be assumed to match MPI ranks; the rank variable identifies the actual MPI process.


## Step Into Operation

At line 16, F5 enters doubleValue(value). The method returns number * 2. For rank 3, the expected parameter is 13. This operation permits inspection of the internal calculation before returning to main.


## Step Return Operation

F7 completes the current method and returns to its caller. After returning from doubleValue, an additional F6 may be needed to complete the assignment. For rank 3, the expected result is 26.


## Step Over Operation

F6 executes the current statement without entering the called method. At line 16, rank 2 has value 12 and should obtain result 24. F5 enters a method, F7 returns from it, and F8 resumes normal execution. These procedures are distinct from the actual screenshots used to verify them.


## Remote Multicore Debugging

The application was launched externally from the Eclipse project's bin directory using:

```cmd
mpjrun.bat -np 4 -dev multicore -debug 8000 HelloMPJ
```

Eclipse attached using Remote MPJExpress Application, Multicore, localhost, port 8000. The selected rank displayed rank 2, size 4 and value 12 at line 16. Application output appeared in CMD rather than the Eclipse Console.


## Distributed-Memory Debugging

The cluster was launched with `mpjrun.bat -np 4 -dev niodev -debug 8000 HelloMPJ`. The generated configuration file at `C:\Users\arqam\mpjdev.conf` was selected in the Remote MPJExpress Application distributed-memory configuration. Eclipse attached to four separate JVMs and stopped each application thread at line 16.

| Port | Rank | Size | Value |
|---|---:|---:|---:|
| 8000 | 0 | 4 | 10 |
| 8002 | 1 | 4 | 11 |
| 8004 | 2 | 4 | 12 |
| 8006 | 3 | 4 | 13 |

Unlike multicore mode, each rank was inspected through a separate JVM connection. All JVMs were on the same physical computer.
