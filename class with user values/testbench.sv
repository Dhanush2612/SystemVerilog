// Code your testbench here
// or browse Examples

module packet_user_values;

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

        p = new(100, 200);

        p.display();

    end

endmodule