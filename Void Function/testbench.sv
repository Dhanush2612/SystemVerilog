// Void Function

module tb;

  int marks[string];

  // Function to print associative array elements
  function void display(input int marks[string]);

    foreach (marks[name])
      $display("%s = %0d", name, marks[name]);

  endfunction

  initial begin

    // Assign values to the associative array
    marks["Student1"] = 85;
    marks["Student2"] = 90;
    marks["Student3"] = 78;

    // Pass associative array to the function
    display(marks);

  end

endmodule