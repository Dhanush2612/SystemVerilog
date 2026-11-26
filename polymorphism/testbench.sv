// Code your testbench here
// or browse Examples

module polymorphism_example;

    class parent;

        virtual function void display();
            $display("Parent display");
        endfunction

    endclass


    class child1 extends parent;

        function void display();
            $display("Child 1 display");
        endfunction

    endclass


    class child2 extends parent;

        function void display();
            $display("Child 2 display");
        endfunction

    endclass


    initial begin

        parent p;

        child1 c1 = new();
        child2 c2 = new();

        p = c1;
        p.display();

        p = c2;
        p.display();

    end

endmodule