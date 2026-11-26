// Code your testbench here
// or browse Examples

module associative_array;

    typedef enum {PINK, BLACK} colour;

    colour fruit[string];

    initial begin

        fruit["fruit1"] = PINK;
        fruit["fruit2"] = BLACK;

        $display("fruit1 = %s", fruit["fruit1"].name());
        $display("fruit2 = %s", fruit["fruit2"].name());

    end

endmodule