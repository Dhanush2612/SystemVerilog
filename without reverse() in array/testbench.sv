// Code your testbench here
// or browse Examples

module tb ();

  int arr1[6] = '{2,6,1,2,0,8};
  int arr2[6];

  initial begin

    for (int i = 0; i < 6; i++) 
      
      begin
      
        arr2[i] = arr1[5-i];
    
      end
    
    $display("The reversed array = %p", arr2);

  end

endmodule