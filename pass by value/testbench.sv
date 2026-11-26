module pass_by_value;

  function automatic int add(int x, int y);

        x = x + 10;
        y = y + 10;

        return x + y;

    endfunction


    initial begin

        int x;
        int y;
        int z;

        x = 10;
        y = 20;

        z = add(x, y);

        $display("Value of x = %0d", x);
        $display("Value of y = %0d", y);
        $display("Value of z = %0d", z);

    end

endmodule