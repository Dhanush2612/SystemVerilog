module tb;

  typedef enum {RED, GREEN, BLUE} color_t;

    typedef struct {
        int id;
        color_t color;
    } data;

    initial begin
        data d1;

        d1 = '{id: 1, color: RED};

        $display("ID = %0d", d1.id);
        $display("Color = %s", d1.color.name());
      
    end

endmodule