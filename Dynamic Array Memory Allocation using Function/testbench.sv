// Dynamic Array Memory Allocation using Function

module dynamic_array_memory;

    integer array1[];
    integer array2[];
    integer array3[];


    // Function to allocate memory
    function void create_memory(
        ref integer arr[],
        input integer size = 10
    );

        arr = new[size];

    endfunction


    initial begin

        // Allocate default size of 10
        create_memory(array1);

        // Allocate specified size
        create_memory(array2, 5);

        create_memory(array3, 8);


        // Display array sizes
        $display("Array1 size = %0d", array1.size());
        $display("Array2 size = %0d", array2.size());
        $display("Array3 size = %0d", array3.size());


        $finish;

    end

endmodule