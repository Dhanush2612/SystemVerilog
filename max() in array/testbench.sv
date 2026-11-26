// Code your testbench here
// or browse Examples

module tb ();
  
  int arr1[6] = '{2,6,1,2,0,8};
  int largest;

  
  initial begin
    
    largest = arr1.max()[0];
    
    $display("The maximum value = %0d", largest);
    
  end
  
endmodule

