# MPJ Express Cluster Configuration

## Machines File

The cluster runtime was configured with a machines file containing localhost. Notepad initially saved machines.txt; the filename was corrected to machines without an extension. The corrected name and contents were verified with dir machines* and type machines. A repository copy is stored in cluster/machines. This is a single-computer cluster-mode test, not a multi-computer experiment.


## MPJ Daemon Administration

The daemon was started, checked and stopped with:

```cmd
mpjdaemon.bat -boot
mpjdaemon.bat -status
netstat -ano | findstr :40055
mpjdaemon.bat -halt
```

Port 40055 was listening. EOFException, XML parsing errors and NullPointerException messages were observed on the daemon side despite successful application results. The daemon was restarted before cluster debugging. The exact cause of the exceptions was not established.
