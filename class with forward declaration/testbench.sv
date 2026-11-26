// Code your testbench here
// or browse Examples

module forward_declaration;

    typedef class packet;

    class controller;

        packet p;

    endclass


    class packet;

        int addr;
        int data;

    endclass


    initial begin

        controller c;

        c = new();

        $display("Forward declaration successful");

    end

endmodule