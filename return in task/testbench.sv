module tb;

  task even_odd(int n);

        if (n % 2 == 0) begin
            $display("Number = %0d", n);
            $display("Result = Even");
            return;
        end

        $display("Number = %0d", n);
        $display("Result = Odd");

    endtask

    initial begin

        even_odd(10);
        even_odd(7);

    end

endmodule