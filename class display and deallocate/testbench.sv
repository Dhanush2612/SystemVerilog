// Code your testbench here
// or browse Examples

module class_ampere;

    class AMPERE;

        string Name;
        int Marks;

        function void display();
            $display("Name = %s, Marks = %0d", Name, Marks);
        endfunction

    endclass


    initial begin

        AMPERE student1;
        AMPERE student2;
        AMPERE student3;

        // Allocate memory / create objects
        student1 = new();
        student2 = new();
        student3 = new();

        // Assign values
        student1.Name = "A";
        student1.Marks = 85;

        student2.Name = "B";
        student2.Marks = 78;

        student3.Name = "C";
        student3.Marks = 90;

        // Display
        student1.display();
        student2.display();
        student3.display();

        // Deallocate one object
        student2 = null;

    end

endmodule