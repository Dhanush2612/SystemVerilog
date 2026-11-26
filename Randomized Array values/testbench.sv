// Code your testbench here
// or browse Examples

module tb;

  int arr[5];

  initial begin

    foreach (arr[i])
      arr[i] = $urandom_range(1, 100);

    $display("Array = %p", arr);

  end

endmodule