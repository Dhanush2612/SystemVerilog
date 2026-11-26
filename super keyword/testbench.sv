// Code your testbench here
// or browse Examples

module super_example;

    class parent;

        function void display();
            $display("Parent display");
        endfunction

    endclass


    class child extends parent;

        function void display();

            $display("Child display");

            super.display();

        endfunction

    endclass


    initial begin

        child c = new();

        c.display();

    end

endmodule