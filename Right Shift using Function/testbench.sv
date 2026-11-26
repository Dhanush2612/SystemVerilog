// Right Shift using Function

module right_shift;

    logic [7:0] data;
    logic [7:0] result;


    function [7:0] shift_right(input [7:0] data);

        shift_right = data >> 1;

    endfunction


    initial begin

        data = 8'b10110110;

        result = shift_right(data);

        $display("Input  = %b", data);
        $display("Output = %b", result);

        $finish;

    end

endmodule
