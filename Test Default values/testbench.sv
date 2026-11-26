module tb;

  // 2-state data types
    bit       b;
    byte      by;
    shortint  si;
    int       i;
    longint   li;

    // 4-state data types
    logic     l;
    reg       r;
    integer   in;
    time      t;

    // Floating-point data types
    real      re;
    realtime  rt;

    // String
    string    s;

    initial begin

        $display("bit       = %b", b);
        $display("byte      = %0d", by);
        $display("shortint  = %0d", si);
        $display("int       = %0d", i);
        $display("longint   = %0d", li);

        $display("logic     = %b", l);
        $display("reg       = %b", r);
        $display("integer   = %0d", in);
        $display("time      = %0t", t);

        $display("real      = %0f", re);
        $display("realtime  = %0f", rt);

        $display("string    = \"%s\"", s);

        $finish;

    end

endmodule