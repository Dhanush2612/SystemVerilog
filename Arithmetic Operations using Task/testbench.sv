// Arithmetic Operations using Task

module arithmetic_tasks;

    integer a, b;
    integer result;


    // Task for addition
    task addition(
        input integer a,
        input integer b,
        output integer result
    );

        result = a + b;

        $display("Addition: %0d + %0d = %0d", a, b, result);

    endtask


    // Task for subtraction
    task subtraction(
        input integer a,
        input integer b,
        output integer result
    );

        result = a - b;

        $display("Subtraction: %0d - %0d = %0d", a, b, result);

    endtask


    // Task for multiplication
    task multiplication(
        input integer a,
        input integer b,
        output integer result
    );

        result = a * b;

        $display("Multiplication: %0d * %0d = %0d", a, b, result);

    endtask


    // Task for division
    task division(
        input integer a,
        input integer b,
        output integer result
    );

        result = a / b;

        $display("Division: %0d / %0d = %0d", a, b, result);

    endtask


    initial begin

        a = 20;
        b = 6;


        addition(a, b, result);

        subtraction(a, b, result);

        multiplication(a, b, result);

        division(a, b, result);


        $finish;

    end

endmodule
