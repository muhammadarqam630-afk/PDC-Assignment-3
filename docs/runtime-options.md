# Runtime configuration
HeapDemo reports allocated and maximum JVM heap. Test settings were -Xms256M -Xmx512M and -Xms512M -Xmx1024M. Multicore ranks share one JVM heap. ArgumentDemo retrieves application parameters returned by MPI.Init and computes (base + rank) * multiplier; missing parameters are handled explicitly.
For logging, back up MPJ_HOME/conf/mpjexpress.conf, enable DEBUG for daemon, launcher and MPI logging, restart the daemon and execute a niodev application. Inspect rank and daemon logs in MPJ_HOME/logs, then restore the backup and restart the daemon.
