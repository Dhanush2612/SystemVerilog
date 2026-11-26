// Multidimensional Array

module multidimensional_array;

    logic [2:0][5:1] array1 [3:0][1:0];

    initial begin

        foreach (array1[i, j])
            array1[i][j] = 'hAAA;

        $display("Array values assigned successfully.");

        $finish;

    end

endmodule