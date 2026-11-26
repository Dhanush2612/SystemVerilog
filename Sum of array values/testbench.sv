// Code your testbench here
// or browse Examples

module tb ();
  
  int arr1[6] = '{2,6,1,2,0,8};
  int result;
  
  initial begin
    
	result = arr1.sum();
    
    $display("The sum of array = %p", result);
    
  end
  
endmodule