module argument_binding_by_name;

  function automatic void fun(int x = 1,
                               int y = 2);

        $display("x = %0d, y = %0d", x, y);

    endfunction


    initial begin

        fun(10, 20);

        fun(.x(30), .y(40));

        fun(.y(60), .x(50));

        fun(.x(70));

        fun(.y(80));

        fun();

        fun(90, .y(100));

    end

endmodule