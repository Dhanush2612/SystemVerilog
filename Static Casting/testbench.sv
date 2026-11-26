// Code your testbench here
// or browse Examples

module static_cast;

    typedef enum {PINK, BLACK} color;

    color fruit;
    int value;

    initial begin

        value = 1;

        // Static casting
        fruit = color'(value);

        $display("value = %0d", value);
        $display("fruit = %s", fruit.name());

    end

endmodule