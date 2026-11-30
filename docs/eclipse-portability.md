\# Portable Eclipse Configuration



\## Problem



The original Eclipse project referenced mpj.jar using an absolute Windows installation path. This could prevent compilation on computers with a different MPJ Express installation directory.



\## Solution



The Eclipse classpath now uses the MPJ\_HOME classpath variable to locate the required MPI library.



\## Configuration



1\. Open Eclipse.

2\. Navigate to Window > Preferences > Java > Build Path > Classpath Variables.

3\. Create a variable named MPJ\_HOME.

4\. Set its value to the local MPJ Express installation directory.

5\. Apply the configuration and refresh the project.

6\. Clean and rebuild the project.



The project references MPJ\_HOME/lib/mpj.jar instead of a machine-specific absolute path.



\## Benefit



This improvement makes the Eclipse project easier to reproduce on other computers without modifying its tracked classpath configuration.



The Eclipse classpath variable must be configured separately on each workstation.

