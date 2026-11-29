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

