// Code your testbench here
// or browse Examples

module tb;

  int marks[];

  initial begin

    marks = new[5];

    marks = '{80, 75, 90, 85, 70};

    $display("Marks = %p", marks);

  end

endmodule