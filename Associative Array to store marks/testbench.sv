// Associative Array to Store Marks of Ampere Students

module associative_array_marks;

    integer marks[string];


    initial begin

        // Store marks using student names as index
        marks["Student1"] = 85;
        marks["Student2"] = 78;
        marks["Student3"] = 92;
        marks["Student4"] = 88;
        marks["Student5"] = 81;


        // Display student names and marks
        foreach (marks[name])
            $display("Name = %s, Marks = %0d", name, marks[name]);


        $finish;

    end

endmodule