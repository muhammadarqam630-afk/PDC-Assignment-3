import mpi.MPI;
import java.util.Arrays;

public class ScatterGather {

    public static void main(String[] args)
            throws Exception {

        MPI.Init(args);

        int rank = MPI.COMM_WORLD.Rank();
        int size = MPI.COMM_WORLD.Size();

        final int UNIT_SIZE = 4;
        final int ROOT = 0;

        // Validate the number of processes
        if (size != 4) {

            if (rank == ROOT) {
                System.out.println(
                    "Error: Exactly four processes required."
                );
            }

            MPI.Finalize();
            return;
        }

        // Create communication buffers
        int[] original = new int[16];
        int[] local = new int[UNIT_SIZE];
        int[] result = new int[16];

        // Root initializes the dataset
        if (rank == ROOT) {

            for (int i = 0; i < original.length; i++) {
                original[i] = i + 1;
            }

            System.out.println(
                "Original Array: "
                + Arrays.toString(original)
            );
        }

        // Distribute four integers to every rank
        MPI.COMM_WORLD.Scatter(
            original, 0, UNIT_SIZE, MPI.INT,
            local, 0, UNIT_SIZE, MPI.INT,
            ROOT
        );

        System.out.println(
            "Rank " + rank
            + " received: "
            + Arrays.toString(local)
        );

        // Perform local computation
        for (int i = 0; i < local.length; i++) {
            local[i] = local[i] * 2;
        }

        System.out.println(
            "Rank " + rank
            + " doubled: "
            + Arrays.toString(local)
        );

        // Collect the modified values
        MPI.COMM_WORLD.Gather(
            local, 0, UNIT_SIZE, MPI.INT,
            result, 0, UNIT_SIZE, MPI.INT,
            ROOT
        );

        // Root displays the final result
        if (rank == ROOT) {

            System.out.println(
                "Final Gathered Array: "
                + Arrays.toString(result)
            );
        }

        MPI.Finalize();
    }
}
