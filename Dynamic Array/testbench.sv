module dynamic_array;

    int mem[];

    initial begin

        // Create dynamic array of size 10
        mem = new[10];

        // Initialize 10 positions
        mem = '{10,11,12,13,14,15,16,17,18,19};

        // Check total size
        $display("Total size = %0d", mem.size());

        // Resize to 20 and retain previous values
        mem = new[20](mem);

        // Initialize the new last 10 positions
        mem[10:19] = '{30,31,32,33,34,35,36,37,38,39};

        // Display values
        $display("mem = %p", mem);

        // Override a previous value
        mem[5] = 100;

        $display("After override = %p", mem);

        // Delete array
        mem.delete();

        // Check size again
        $display("Total size after delete = %0d", mem.size());

    end

endmodule