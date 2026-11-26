// Array Query Functions

module array_query_functions;

    bit [3:0][0:2][7:0] memory[5:0][2:0];

    integer i;


    // Find number of dimensions
    initial begin

        $display("$dimensions = %0d", $dimensions(memory));

        // Find total number of bits
        $display("$bits = %0d", $bits(memory));

        // Find left index of 3rd dimension
        $display("$left = %0d", $left(memory, 3));

        // Find right index of 5th dimension
        $display("$right = %0d", $right(memory, 5));

      // Find low index of 1st dimension
        $display("$low = %0d", $low(memory, 1));

        // Find high index of 2nd dimension
        $display("$high = %0d", $high(memory, 2));

        // Find increment of 4th dimension
        $display("$increment = %0d", $increment(memory, 4));

        // Find size of 1st dimension
        $display("$size = %0d", $size(memory));


        // Assign values to all array elements
        memory = '{default: 1'b1};


        // Assign values to all 2nd elements of 1st dimension
        for (i = 0; i < 3; i = i + 1)
            memory[1][i] = '0;


        // Find number of bits stored by each element
        $display("Bits per element = %0d", $bits(memory[0][0]));


        $finish;

    end

endmodule