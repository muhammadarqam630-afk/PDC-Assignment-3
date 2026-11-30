import mpi.MPI;

public class HelloMPJ {

    public static void main(String[] args)
            throws Exception {

        MPI.Init(args);

        int rank = MPI.COMM_WORLD.Rank();

        int size = MPI.COMM_WORLD.Size();

        int value = rank + 10;

        int result = doubleValue(value);

        System.out.println(
            "Rank: " + rank
            + " | Total processes: " + size
            + " | Result: " + result
        );

        MPI.Finalize();
    }

    static int doubleValue(int number) {
        return number * 2;
    }
}