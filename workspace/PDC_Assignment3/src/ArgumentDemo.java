import mpi.MPI;

public class ArgumentDemo {

    public static void main(String[] args)
            throws Exception {

        String[] appArgs = MPI.Init(args);

        int rank = MPI.COMM_WORLD.Rank();
        int size = MPI.COMM_WORLD.Size();

        if (appArgs.length < 2) {

            if (rank == 0) {
                System.out.println(
                    "Please provide two numbers."
                );
            }

            MPI.Finalize();
            return;
        }

        int base = Integer.parseInt(appArgs[0]);

        int multiplier = Integer.parseInt(appArgs[1]);

        int value = base + rank;

        int result = value * multiplier;

        System.out.println(
            "Rank: " + rank
            + " | Size: " + size
            + " | Base: " + base
            + " | Multiplier: " + multiplier
            + " | Result: " + result
        );

        MPI.Finalize();
    }
}