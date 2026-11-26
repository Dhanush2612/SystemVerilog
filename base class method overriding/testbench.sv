// Code your testbench here
// or browse Examples

module overriding_example;

    class parent;

        virtual function void display();
            $display("Parent display");
        endfunction

    endclass


    class child extends parent;

        function void display();
            $display("Child display");
        endfunction

    endclass


    initial begin

        child c = new();

        c.display();

    end

endmodule