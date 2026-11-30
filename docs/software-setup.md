\# Software Installation and Environment Setup



\## Software Prerequisites



The following software components were configured to establish the development environment for the PDC assignment.



| Software | Version | Purpose |

|---|---|---|

| Windows | Windows 11, Build 26300.9974 | Operating system used for implementation. |

| Java JDK | OpenJDK 17.0.21.1 | Compiles and executes Java applications. |

| MPJ Express | 0.44 | Provides MPI-style communication functionality for Java. |

| Eclipse IDE | 2026 release | Provides Java development and debugging tools. |

| MPJ Express Debugger | 1.0.0 | Provides MPJ execution and remote debugging configurations in Eclipse. |

| Git | 2.56.0.windows.2 | Maintains source code version history. |

| GitHub | Online platform | Stores and manages the assignment repository. |



\## Purpose of the Development Environment



Java is used as the primary programming language. MPJ Express provides the required message-passing functions, while Eclipse provides an integrated environment for writing, executing and debugging Java applications.



Git and GitHub are used to maintain version control, document implementation progress and preserve the history of meaningful changes.



Microsoft MPI and Visual Studio will also be required for the native MPI implementation in Question 2. Their installation and configuration will be documented separately.

\## Java Installation Verification



Java Development Kit 17 was selected for the implementation of MPJ Express applications.



The Java runtime and compiler were verified through Windows Command Prompt using the following commands:



\- `java -version`

\- `javac -version`

\- `where javac`



The java -version command displays the installed Java runtime version. The javac -version command verifies the availability of the Java compiler. The where javac command can be used to locate the compiler executable.



\### Verified Results



\- Java runtime: OpenJDK 17.0.21.1

\- Java compiler: javac 17.0.21.1

\- Java architecture: 64-bit

\- Java distribution: Eclipse Temurin



The runtime and compiler were successfully detected through Command Prompt.



Multiple Java versions were available in Eclipse, including Java 17, Java 21 and Java 25. Java 17 was selected for the assignment project to maintain consistency between the Eclipse development environment and Command Prompt execution.



The existing Java 17 installation was registered in Eclipse, and the project compiler compliance level was configured accordingly.

## MPJ_HOME Environment Variable Configuration

The MPJ_HOME environment variable identifies the installation directory of MPJ Express. It allows the MPJ runtime and associated scripts to locate the required libraries, configuration files and execution components.

### Installation Directory

MPJ Express was installed in the following directory:

`C:\mpj-v0_44\mpj-v0_44`

### Configuration Procedure

1. Open the Windows Run dialog using Windows + R.
2. Enter sysdm.cpl and press Enter.
3. Open the Advanced tab.
4. Select Environment Variables.
5. Create or configure the MPJ_HOME environment variable.
6. Set its value to the MPJ Express installation directory.
7. Save the configuration.

### Verification Command

`echo %MPJ_HOME%`

### Actual Result

`C:\mpj-v0_44\mpj-v0_44`

The output confirmed that the MPJ_HOME environment variable was configured correctly and pointed to the intended MPJ Express installation.
## Windows Path Configuration

The Windows Path environment variable allows executable programs and scripts to be accessed from Command Prompt without entering their complete installation paths.

### Initial Problem

Although the MPJ_HOME environment variable was configured correctly, Windows could not locate the MPJ launcher.

The following command was executed:

`where mpjrun.bat`

The system returned:

`INFO: Could not find files for the given pattern(s).`

This indicated that the MPJ launcher was not accessible through the current Windows Path configuration.

### Troubleshooting Procedure

1. Open Windows System Properties using sysdm.cpl.
2. Navigate to Advanced and select Environment Variables.
3. Select the Path variable.
4. Add the following entry:

`%MPJ_HOME%\bin`

5. Save the environment variable configuration.
6. Close the existing Command Prompt window.
7. Open a new Command Prompt window.
8. Execute the launcher verification command again.

### Successful Verification

The following command was executed:

`where mpjrun.bat`

The system returned:

`C:\mpj-v0_44\mpj-v0_44\bin\mpjrun.bat`

The result confirmed that the Windows Path configuration issue was resolved and that MPJ Express could be launched directly through Command Prompt.
## MPJ Express Launcher and Library Verification

After configuring the environment variables, the availability of the MPJ Express launcher and Java library was verified.

### Launcher Verification

Command:

`where mpjrun.bat`

Actual output:

`C:\mpj-v0_44\mpj-v0_44\bin\mpjrun.bat`

The mpjrun.bat script is responsible for launching MPJ Express applications on Windows. It processes execution parameters such as the number of processes, communication device and application class.

### Library Verification

Command:

`dir "%MPJ_HOME%\lib\mpj.jar"`

The command confirmed the presence of the mpj.jar library in the following directory:

`C:\mpj-v0_44\mpj-v0_44\lib`

The verified file size was 328,297 bytes.

### Purpose of mpj.jar

The mpj.jar library provides the Java classes and methods required for MPI communication, including:

- MPI.Init()
- MPI.Finalize()
- MPI.COMM_WORLD.Rank()
- MPI.COMM_WORLD.Size()
- MPI.COMM_WORLD.Send()
- MPI.COMM_WORLD.Recv()
- MPI.COMM_WORLD.Scatter()
- MPI.COMM_WORLD.Gather()

The library was successfully integrated into the Eclipse Java project through the Java Build Path configuration.

The associated log4j-1.2.11.jar dependency was also displayed under Referenced Libraries.

### Verification Result

The Java runtime, Java compiler, MPJ launcher, MPJ library and environment variables were successfully verified. The development environment was ready for parallel Java application implementation.
