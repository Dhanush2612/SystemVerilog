// Code your testbench here
// or browse Examples

module dynamic_cast_tb;

    typedef enum {RED, GREEN, BLUE} color_t;

    int value;
    color_t color;

    initial begin

        value = 1;

        // Dynamic casting
        if ($cast(color, value))
            $display("Dynamic cast successful");
        else
            $display("Dynamic cast failed");

        $display("Value = %0d", color);

    end

endmodule