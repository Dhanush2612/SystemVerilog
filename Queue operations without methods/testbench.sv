// Code your testbench here
// or browse Examples

module tb;

    int q[$];
    int data;

    initial begin

        q = '{10, 20, 30};

        $display("Initial queue = %p", q);

        data = 40;
        q = {q, data};

        $display("After push_back = %p", q);

        data = 5;
        q = {data, q};

        $display("After push_front = %p", q);

        data = q[0];
        q = q[1:$];

        $display("Popped front = %0d", data);
        $display("After pop_front = %p", q);

        data = q[$];
        q = q[0:$-1];

        $display("Popped back = %0d", data);
        $display("After pop_back = %p", q);

        $finish;

    end

endmodule