# Question 4: Collective communication
Rank 0 initializes integers 1 through 16. Scatter distributes four consecutive integers to each of four ranks. Each rank doubles its local elements. Gather collects the blocks in rank order at rank 0.
Both calls accept send buffer, send offset, send count, send datatype, receive buffer, receive offset, receive count, receive datatype and root. Counts are four per rank, offsets zero, types MPI.INT and root zero. All ranks call both collectives in the same order. Gather receive count is per contributing rank, not the total array length.
