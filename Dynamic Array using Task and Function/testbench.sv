// Dynamic Array Using Task and Function

module dynamic_array_task_function;

    integer dy_ar[];


    // Task to allocate the array
    task allocate_array(input integer size);

        dy_ar = new[size];

    endtask


    // Function to return the array size
    function integer get_size(input integer array[]);

        get_size = array.size();

    endfunction


    initial begin

        // Allocate array with size 5
        allocate_array(5);

        $display("Array size = %0d", get_size(dy_ar));

        $finish;

    end

endmodule