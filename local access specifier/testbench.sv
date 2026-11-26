// Code your testbench here
// or browse Examples

module local_example;

    class parent;

        local int a;

        function void display();
            a = 10;
            $display("a = %0d", a);
        endfunction

    endclass

    initial begin

        parent p = new();

        p.display();

    end

endmodule