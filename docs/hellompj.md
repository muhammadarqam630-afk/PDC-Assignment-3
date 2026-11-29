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

