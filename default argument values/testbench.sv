module default_argument_values;

  task display(int x = 10,
                 int y = 20,
                 int z = 30);

        $display("%0d %0d %0d", x, y, z);

    endtask


    initial begin

        display();
        display(5);
        display(5, 15);
        display(5, 15, 25);

    end

endmodule