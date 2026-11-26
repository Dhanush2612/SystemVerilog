// Code your testbench here
// or browse Examples

module tb;

  bit arr[5] = '{1, 0, 1, 1, 0};
  int count = 0;

  initial begin

    for (int i = 0; i < 5; i++) begin
      if (arr[i] == 1)
        count++;
    end

    $display("Number of 1s = %0d", count);

  end

endmodule