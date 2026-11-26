// Packed and Unpacked Multidimensional Arrays

module array_dimensions;

  bit [7:0] array1 [3:0][1:0];

  bit [2:0][5:1] array2;

  initial begin

    foreach (array1[i, j])
      array1[i][j] = 'hAA;

    foreach (array1[i, j])
      $display("array1[%0d][%0d] = %h", i, j, array1[i][j]);

    array2 = '0;

    $display("array2 = %b", array2);

  end

endmodule