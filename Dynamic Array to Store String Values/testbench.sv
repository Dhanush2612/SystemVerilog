// Dynamic Array to Store String Values

module dynamic_array_string;

    string arr[];


    initial begin

        // Allocate array with size 5
        arr = new[5];

        $display("Array size = %0d", arr.size());


        // Store different string values
        arr[0] = "Ampere";
        arr[1] = "VLSI";
        arr[2] = "SystemVerilog";
        arr[3] = "Digital";
        arr[4] = "Verilog";


        // Resize array to 15 while preserving old values
        arr = new[15](arr);

        $display("Array size = %0d", arr.size());


        // Display all array elements
        foreach (arr[i])
            $display("arr[%0d] = %s", i, arr[i]);


        // Delete the entire array
        arr.delete();

        $display("Array size = %0d", arr.size());


        $finish;

    end

endmodule