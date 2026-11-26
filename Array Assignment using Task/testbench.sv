// Array Assignment using Task

module task_array_assignment;

    integer arr[5];
    integer i;


    task assign_values;

        for (i = 0; i < 5; i = i + 1)
            arr[i] = i + 1;

    endtask


    initial begin

        assign_values;

        for (i = 0; i < 5; i = i + 1)
            $display("arr[%0d] = %0d", i, arr[i]);

        $finish;

    end

endmodule