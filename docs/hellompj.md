\# HelloMPJ Parallel Application



\## Program Objective



The HelloMPJ application demonstrates the basic execution of multiple MPI processes using MPJ Express.



Each process identifies its MPI rank, calculates a rank-dependent integer and passes that integer to a method that multiplies it by two.



\## Application Logic



1\. Import the mpi.MPI library.

2\. Initialize the MPI environment using MPI.Init(args).

3\. Retrieve the current process rank.

4\. Retrieve the total number of participating processes.

5\. Add 10 to the process rank.

6\. Pass the calculated value to the doubleValue method.

7\. Display the rank, communicator size and calculated result.

8\. Finalize the MPI environment.



\## Source File



`workspace/PDC\_Assignment3/src/HelloMPJ.java`



The application provides a simple example for understanding parallel execution and debugging individual MPI ranks.
## MPI Rank and Communicator Size

### Rank Identification

The current MPI process is identified using:

`int rank = MPI.COMM_WORLD.Rank();`

When four processes participate in MPI_COMM_WORLD, the assigned ranks are 0, 1, 2 and 3.

### Communicator Size

The total number of participating MPI processes is obtained using:

`int size = MPI.COMM_WORLD.Size();`

For the four-process execution, every rank obtains a communicator size of 4.

### Rank-Dependent Computation

Each process calculates its own value using:

`int value = rank + 10;`

The value is then multiplied by two through the doubleValue method.

| Rank | Size | Original Value | Calculated Result |
|---|---|---|---|
| 0 | 4 | 10 | 20 |
| 1 | 4 | 11 | 22 |
| 2 | 4 | 12 | 24 |
| 3 | 4 | 13 | 26 |

Although all processes execute the same Java program, their individual rank values allow them to perform different calculations. This demonstrates the Single Program, Multiple Data programming model.
## Command Prompt Compilation and Execution

The HelloMPJ application was compiled and executed independently of the Eclipse launcher using Windows Command Prompt.

### Navigate to the Project

```cmd
cd /d "C:\PDC-Assignment-3\workspace\PDC_Assignment3"
```

### Compile with Debugging Information

```cmd
javac -g -cp "%MPJ_HOME%\lib\mpj.jar" -d bin src\HelloMPJ.java
```

### Command Explanation

- javac: Invokes the Java compiler.
- -g: Includes debugging information and local variable information.
- -cp: Specifies the external Java classpath.
- mpj.jar: Provides the MPI library.
- -d bin: Specifies the destination directory for compiled classes.
- src\HelloMPJ.java: Identifies the Java source file.

### Execute the Application

```cmd
cd bin
mpjrun.bat -np 4 -dev multicore HelloMPJ
```

The compiled application was successfully launched through the MPJ runtime. External execution with debugging enabled was also verified during the remote debugging exercise.
