module tb;

  function string even_odd(int n);

        if (n % 2 == 0)
            return "Even";
        else
            return "Odd";

    endfunction

    initial begin
        int n;

        n = 10;

        $display("Number = %0d", n);
        $display("Result = %s", even_odd(n));
      
    end

endmodule