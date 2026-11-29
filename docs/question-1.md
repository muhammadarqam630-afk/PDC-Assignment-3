\# Question 1: IDE Setup, Debugger Integration and Debugging Workflows



\## Introduction



The purpose of Question 1 is to configure Eclipse IDE for parallel Java application development using MPJ Express and demonstrate local, remote and distributed-memory debugging.



The implementation includes multicore execution, breakpoint configuration, individual process inspection and debugging through network sockets.



\## Eclipse IDE Installation



Eclipse IDE for Java Developers was configured as the primary integrated development environment for the assignment.



The Eclipse installation was located at:



`C:\\Users\\arqam\\eclipse\\java-2026-09\\eclipse`



Eclipse provides source code editing, Java compilation, execution configurations, breakpoint management and variable inspection.



\## MPJ Express Debugger Installation



The MPJ Express Debugger version 1.0.0 was obtained and extracted.



The debugger plugin file was identified as:



`MPJ\_Express\_Debugger\_1.0.0.jar`



The debugger plugin extends Eclipse by providing execution and debugging configurations specifically designed for MPJ Express applications.



\## Initial Plugin Integration



The debugger JAR file was initially copied into the Eclipse plugins directory:



`C:\\Users\\arqam\\eclipse\\java-2026-09\\eclipse\\plugins`



After copying the file, Eclipse was launched and the Run Configurations window was inspected to verify whether the MPJExpress Application configuration was available.
## Initial MPJ Debugger Recognition Issue

During the initial debugger integration, the MPJExpress Application option was not displayed in the Eclipse Run Configurations window.

The available configuration types included:

- Java Application
- Java Applet
- JUnit
- Maven Build
- Gradle Task
- Gradle Test
- Launch Group

However, the MPJExpress Application configuration was missing.

### Investigation

The Eclipse installation directory was inspected to verify that the debugger plugin had been copied correctly.

The MPJ_Express_Debugger_1.0.0.jar file was present inside the plugins directory. Therefore, the problem was not caused by the absence of the downloaded plugin file.

Possible causes included:

- Eclipse plugin registration issues.
- Outdated plugin cache information.
- Compatibility differences between the legacy MPJ debugger and the newer Eclipse installation.

The next troubleshooting step was to refresh the Eclipse plugin cache and use an alternative plugin installation directory before considering the installation of an older Eclipse version.
## Resolution of MPJ Debugger Integration Issue

The debugger recognition issue was resolved by refreshing the Eclipse plugin cache and using the dropins directory as an alternative plugin installation location.

### Troubleshooting Procedure

1. Eclipse IDE was closed completely.
2. The Eclipse installation directory was located.
3. The debugger plugin installation was checked.
4. The dropins directory was used for manual plugin integration.
5. Command Prompt was opened.
6. The working directory was changed to the Eclipse installation directory.
7. Eclipse was launched with plugin cache refresh and console logging options.

### Execution Commands

`cd /d "C:\Users\arqam\eclipse\java-2026-09\eclipse"`

`eclipse.exe -clean -consoleLog`

### Command Explanation

The -clean parameter instructs Eclipse to refresh its cached plugin and runtime configuration information.

The -consoleLog parameter enables console logging, which can assist in identifying plugin initialization and compatibility problems.

### Successful Verification

After applying the troubleshooting procedure, the Run Configurations window was opened again.

The MPJExpress Application option was successfully displayed.

The Debug Configurations window also provided the Remote MPJExpress Application option for remote debugging.

This confirmed that Eclipse recognized the MPJ debugger plugin and that the plugin integration issue had been resolved.

Reinstallation of Eclipse or MPJ Express was not required.

### Final Result

The Eclipse development environment was successfully prepared for multicore execution, remote JVM attachment and distributed-memory debugging using MPJ Express.
## Java Project Creation

A Java project named PDC_Assignment3 was created in Eclipse IDE to implement and test MPJ Express applications.

### Project Location

`C:\PDC-Assignment-3\workspace\PDC_Assignment3`

### Configuration Procedure

1. Open Eclipse IDE.
2. Select File > New > Java Project.
3. Enter PDC_Assignment3 as the project name.
4. Configure separate directories for source code and compiled classes.
5. Complete the project creation wizard.

The src directory contains Java source files, while the bin directory contains compiled Java class files.

The module-info.java file was removed to maintain a non-modular Java project suitable for the legacy MPJ Express library.
## MPJ Library Integration

The MPJ Express library was integrated into the Eclipse Java project to provide access to MPI communication functions.

### Configuration Procedure

1. Right-click PDC_Assignment3 in Package Explorer.
2. Select Properties.
3. Open Java Build Path.
4. Select the Libraries tab.
5. Select Classpath.
6. Click Add External JARs.
7. Navigate to the MPJ Express library directory.
8. Select mpj.jar.
9. Apply and save the configuration.

### Library Location

`C:\mpj-v0_44\mpj-v0_44\lib\mpj.jar`

The mpj.jar and its associated log4j-1.2.11.jar dependency appeared under Referenced Libraries.

Successful integration allowed the Java application to import mpi.MPI and access the MPJ communication methods.
## Java Version Compatibility

The initial Eclipse project was configured to use Java 25, while Windows Command Prompt was using Java 17.

To maintain consistency between Eclipse compilation and external MPJ execution, Java 17 was selected for the project.

### Configuration Procedure

1. Open Window > Preferences.
2. Navigate to Java > Installed JREs.
3. Select the existing Java 17 installation.
4. Open the properties of PDC_Assignment3.
5. Select Java Build Path > Libraries.
6. Edit the JRE System Library.
7. Select the Java 17 installation.
8. Open Java Compiler settings.
9. Configure compiler compliance level 17.
10. Apply the changes and rebuild the project.

Java 17 was subsequently used successfully for compiling, executing and debugging MPJ Express applications.
## Multicore Execution Configuration

The MPJExpress Application configuration was used to execute HelloMPJ with four MPI ranks.

### Configuration Procedure

1. Open Run > Run Configurations.
2. Create an MPJExpress Application configuration.
3. Select PDC_Assignment3 as the project.
4. Select HelloMPJ as the main class.
5. Open the MPJ Parameters tab.
6. Specify the MPJ Express installation directory.
7. Set the number of processes to 4.
8. Select multicore as the communication device.
9. Select Java 17 as the execution runtime.
10. Apply the configuration and execute the application.

### Configuration Parameters

| Parameter | Value |
|---|---|
| Project | PDC_Assignment3 |
| Main Class | HelloMPJ |
| MPJ_HOME | C:\mpj-v0_44\mpj-v0_44 |
| Number of Processes | 4 |
| Device | multicore |
| Java Runtime | Java 17 |

Multicore mode allows multiple logical MPI ranks to execute as threads within a shared JVM on a single computer.


## Working Directory Configuration and Conclusion

The explicit working-directory test used:

```cmd
mpjrun.bat -np 4 -dev niodev -wdir "C:\PDC-Assignment-3\workspace\PDC_Assignment3\bin" HelloMPJ
```

The -wdir option specifies the directory used for application execution. The remaining stepping, resume and working-directory exercises were reported complete by the student; individual final outputs were not independently reviewed here.

Question 1 established a working Java 17 and MPJ Express 0.44 environment, including multicore execution, socket attachment, remote MPJ debugging, daemon administration and distributed-memory debugging with four separate JVMs on localhost. Screenshot evidence must be maintained separately using genuine captured images.
