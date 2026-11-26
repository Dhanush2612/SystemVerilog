// Array Sum using Function

module function_array_sum;

    integer arr[5];
    integer i;
    integer sum;


    function integer array_sum;

        array_sum = 0;

        for (i = 0; i < 5; i = i + 1)
            array_sum = array_sum + arr[i];

    endfunction


    initial begin

        arr[0] = 10;
        arr[1] = 20;
        arr[2] = 30;
        arr[3] = 40;
        arr[4] = 50;

        sum = array_sum;

        $display("Sum of array elements = %0d", sum);

        $finish;

    end

endmodule