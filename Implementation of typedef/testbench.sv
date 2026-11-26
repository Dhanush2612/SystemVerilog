module tb;

    typedef enum {PINK, BLACK} colour;

    colour fruit1;
    colour fruit2;

    initial begin

        fruit1 = PINK;
        fruit2 = BLACK;

        $display("fruit1 = %s", fruit1.name());
        $display("fruit2 = %s", fruit2.name());

    end

endmodule