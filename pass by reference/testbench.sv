module pass_by_reference;

  task automatic add(ref int x,
                       ref int y);

        x = x + 10;
        y = y + 10;

    endtask


    initial begin

        int x;
        int y;

        x = 10;
        y = 20;

        add(x, y);

        $display("Value of x = %0d", x);
        $display("Value of y = %0d", y);

    end

endmodule