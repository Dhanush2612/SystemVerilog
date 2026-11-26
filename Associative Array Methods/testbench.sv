// Code your testbench here
// or browse Examples

module associative_array;

    int students[string];
    string index;

    initial begin

        // Add Ampere students
        students["Student1"] = 1;
        students["Student2"] = 2;
        students["Student3"] = 3;
        students["Student4"] = 4;
        students["Student5"] = 5;

        // num() - number of elements
        $display("Number of students = %0d", students.num());

        // exists() - check whether index exists
        if (students.exists("Student3"))
            $display("Student3 exists");

        // first() - first index
        void'(students.first(index));
        $display("First student = %s", index);

        // last() - last index
        void'(students.last(index));
        $display("Last student = %s", index);

        // next() - next index
        void'(students.first(index));
        void'(students.next(index));
        $display("Next student = %s", index);

        // prev() - previous index
        void'(students.last(index));
        void'(students.prev(index));
        $display("Previous student = %s", index);

        // delete() - delete one element
        students.delete("Student3");

        $display("Number after deletion = %0d", students.num());

    end

endmodule