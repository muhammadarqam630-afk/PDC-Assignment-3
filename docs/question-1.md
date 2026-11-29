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
