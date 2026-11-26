// Code your testbench here
// or browse Examples

module protected_example;

    class parent;

        protected int marks;

        function void set_marks();
            marks = 80;
        endfunction

    endclass


    class child extends parent;

        function void display_marks();
            $display("Marks = %0d", marks);
        endfunction

    endclass


    initial begin

        child c = new();

        c.set_marks();
        c.display_marks();

        // c.marks = 90;  // ERROR: outside access not allowed

    end

endmodule