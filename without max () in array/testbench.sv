// Code your testbench here
// or browse Examples

module tb ();
  
  int arr1[6] = '{2,6,1,2,0,8};
  int largest;

  
  initial begin
    
    largest = arr1[0];
    
    foreach (arr1[i]) 
      
      begin
    
        if (arr1[i] > largest)
      
      	largest = arr1[i];
        
      end
    
    $display("The maximum value = %0d", largest);
    
  end
  
endmodule
