// Code your testbench here
// or browse Examples

module tb ();
  
  int arr1[6] = '{2,6,1,2,0,8};
  int smallest;

  
  initial begin
    
    smallest = arr1[0];
    
    foreach (arr1[i]) 
      
      begin
    
        if (arr1[i] < smallest)
      
      	smallest = arr1[i];
        
      end
    
    $display("The minimum value = %0d", smallest);
    
  end
  
endmodule

