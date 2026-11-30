import mpi.MPI;

public class HeapDemo {

    public static void main(String[] args)
            throws Exception {

        MPI.Init(args);

        int rank = MPI.COMM_WORLD.Rank();

        Runtime runtime = Runtime.getRuntime();

        long allocatedMemory =
                runtime.totalMemory() / (1024 * 1024);

        long maximumMemory =
                runtime.maxMemory() / (1024 * 1024);

        System.out.println(
            "Rank: " + rank
            + " | Allocated Heap: " + allocatedMemory + " MB"
            + " | Maximum Heap: " + maximumMemory + " MB"
        );

        MPI.Finalize();
    }
}