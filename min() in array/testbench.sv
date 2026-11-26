// Code your testbench here
// or browse Examples

module tb ();
  
  int arr1[6] = '{2,6,1,2,0,8};
  int smallest;

  
  initial begin
    
    smallest = arr1.min()[0];
    
    $display("The minimum value = %0d", smallest);
    
  end
  
endmodule