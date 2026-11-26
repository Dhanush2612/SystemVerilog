// Function Using Named Arguments

module function_named_arguments;

    integer result;


    function integer calculate(
        input integer a,
        input integer b,
        input integer c
    );

        calculate = (a + b) * c;

    endfunction


    initial begin

        // Pass arguments using their names
        result = calculate(.c(2), .a(10), .b(5));

        $display("Result = %0d", result);


        $finish;

    end

endmodule