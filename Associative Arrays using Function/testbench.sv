// Associative Arrays Using Function

module associative_array_function;

    integer array1[string];
    integer array2[string];
    integer array3[string];


    // Function to populate the array
    function void populate(ref integer arr[string]);

        arr["Student1"] = 85;
        arr["Student2"] = 90;
        arr["Student3"] = 78;

    endfunction


    initial begin

        // Populate all three arrays using one function
        populate(array1);
        populate(array2);
        populate(array3);


        // Display array values
        foreach (array1[name])
            $display("Array1 : %s = %0d", name, array1[name]);

        foreach (array2[name])
            $display("Array2 : %s = %0d", name, array2[name]);

        foreach (array3[name])
            $display("Array3 : %s = %0d", name, array3[name]);


        $finish;

    end

endmodule