\# Question 1 Testing and Execution Results



\## Test 1: Multicore Execution



\### Test Objective



Verify that HelloMPJ executes successfully with four MPI ranks using the multicore communication device.



\### Test Configuration



\- MPJ Express version: 0.44

\- Java runtime: Java 17

\- Execution device: multicore

\- Number of processes: 4

\- Execution environment: Eclipse IDE



\### Actual Output



```

MPJ Express (0.44) is started in the multicore configuration



Rank: 0 | Total processes: 4 | Result: 20

Rank: 1 | Total processes: 4 | Result: 22

Rank: 2 | Total processes: 4 | Result: 24

Rank: 3 | Total processes: 4 | Result: 26

```



\### Test Result



PASS



All four MPI ranks produced the expected numerical results. The application terminated successfully without an application-level error.



The test confirmed successful integration of Java, Eclipse and MPJ Express.



## Test 2: NIO Cluster Execution

Command: `mpjrun.bat -np 4 -dev niodev HelloMPJ`

| Rank | Expected | Observed |
|---|---:|---:|
| 0 | 20 | 20 |
| 1 | 22 | 22 |
| 2 | 24 | 24 |
| 3 | 26 | 26 |

Result: PASS for the application output. All four processes produced the expected values and stopped. Daemon-side exceptions are documented separately. The test used localhost.
