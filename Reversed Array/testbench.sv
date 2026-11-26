// Code your testbench here
// or browse Examples

module tb ();
  
  int arr1[6] = '{2,6,1,2,0,8};
  
  initial begin
    
	arr1.reverse();
    
    $display("The reversed array = %p", arr1);
    
  end
  
endmodule