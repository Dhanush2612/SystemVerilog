// Code your testbench here
// or browse Examples

module dynamic_array_resize;

    int arr[];

    initial begin

        arr = new[3];
        arr = '{10, 20, 30};

        // Increase size to 4 and keep old values
        arr = new[4](arr);

        // Add new element
        arr[3] = 40;

        $display("Array = %p", arr);

    end

endmodule