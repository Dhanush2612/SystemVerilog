// Code your testbench here
// or browse Examples

module this_example;

    class packet;

        int addr;
        int data;

        function new(int addr, int data);

            this.addr = addr;
            this.data = data;

        endfunction

        function void display();
            $display("Address = %0d, Data = %0d",
                     addr, data);
        endfunction

    endclass


    initial begin

        packet p;

        p = new(10, 20);

        p.display();

    end

endmodule