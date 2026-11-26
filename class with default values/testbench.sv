// Code your testbench here
// or browse Examples

module packet_default;

    class packet;

        int addr;
        int data;

        function new();
            addr = 10;
            data = 30;
        endfunction

        function void display();
            $display("Address = %0d, Data = %0d", addr, data);
        endfunction

    endclass


    initial begin

        packet p;

        p = new();

        p.display();

    end

endmodule