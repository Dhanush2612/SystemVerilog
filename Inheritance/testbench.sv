// Code your testbench here
// or browse Examples

module inheritance;

    class base;

        logic [3:0] in;
        logic out;

    endclass


    class child extends base;

        logic [1:0] select;

        function void mux();

            case(select)
                2'b00: out = in[0];
                2'b01: out = in[1];
                2'b10: out = in[2];
                2'b11: out = in[3];
            endcase

        endfunction

    endclass


    initial begin

        child c = new();

        c.in = 4'b1010;
        c.select = 2'b10;

        c.mux();

        $display("Input  = %b", c.in);
        $display("Select = %b", c.select);
        $display("Output = %b", c.out);

    end

endmodule