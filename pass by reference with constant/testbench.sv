module tb;

  function automatic int sum(const ref int x, y);

        return x + y;

    endfunction


    initial begin

        int x;
        int y;
        int z;

        x = 15;
        y = 25;

        z = sum(x, y);

        $display("Value of x = %0d", x);
        $display("Value of y = %0d", y);
        $display("Value of z = %0d", z);

    end

endmodule