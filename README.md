# PDC Lab Assignment 3



## Course Information



- University: Air University Kharian Campus

- Course: Parallel and Distributed Computing Lab

- Course Code: CS-426L

- Semester: Fall 2026

- Programming Language: Java



## Introduction



This assignment focuses on the practical implementation of parallel and distributed computing using MPI and MPJ Express. MPJ Express allows Java applications to execute multiple processes and exchange information through message-passing operations.



The assignment explores parallel application execution, debugging, cluster communication, native MPI integration, point-to-point communication and collective communication.



## Assignment Objectives



- Install and configure MPJ Express on Windows.

- Integrate the MPJ Express debugger with Eclipse IDE.

- Execute parallel Java applications using multicore mode.

- Perform local and remote debugging.

- Configure distributed-memory execution using MPJ daemons.

- Explore niodev, hybdev and native communication devices.

- Understand native MPI integration through JNI.

- Implement point-to-point communication using Send and Recv.

- Implement collective communication using Scatter and Gather.

- Maintain implementation documentation and version history using GitHub.

## Repository Structure



The repository is organized into separate directories to maintain readable source code, configuration files, documentation and implementation evidence.



| Directory | Description |

|---|---|

| workspace/PDC\_Assignment3 | Eclipse Java project containing MPI application source code and project configuration. |

| docs | Technical explanations, software configuration and assignment documentation. |

| cluster | Machines files and cluster-related configuration. |

| native | Planned native MPI and JNI DLL implementation files. |

| screenshots | Screenshots demonstrating implementation and execution results. |

| tests | Testing procedures, expected results and actual observations. |



Generated Java class files, temporary logs, Eclipse workspace metadata and compiled binaries are excluded from version control through the .gitignore file.



Development is maintained on the arqam/assignment-3 branch to keep implementation changes separate from the main branch.

## Instructor navigation

- [Assignment index](docs/assignment-index.md)
- [Quick start](docs/quick-start.md)
- [Native rebuild](docs/rebuild-native.md)
- [Troubleshooting](docs/troubleshooting.md)
- [Regression evidence procedure](docs/regression-evidence.md)
- [Submission checklist](docs/submission-checklist.md)
