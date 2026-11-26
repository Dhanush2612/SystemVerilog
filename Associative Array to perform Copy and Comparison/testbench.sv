// Associative Array Copy and Comparison Report

module associative_array_copy_compare;

    integer asso_array1[string];
    integer asso_array2[string];


    // Task to copy elements from array1 to array2
    task copy_array;

        foreach (asso_array1[name])
            asso_array2[name] = asso_array1[name];

    endtask


    // Task to compare both arrays
    task compare;

        foreach (asso_array1[name]) begin

            if (asso_array1[name] == asso_array2[name])
                $display("%s : Match", name);
            else
                $display("%s : Mismatch", name);

        end

    endtask


    initial begin

        // Store data in first array
        asso_array1["Student1"] = 85;
        asso_array1["Student2"] = 90;
        asso_array1["Student3"] = 78;


        // Copy array1 to array2
        copy_array;


        // Modify one value in array2 for comparison
        asso_array2["Student2"] = 95;


        // Generate comparison report
        compare;


        $finish;

    end

endmodule