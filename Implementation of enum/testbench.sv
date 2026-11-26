module tb;

    // Define enum for weekdays with assigned values
    typedef enum int {
      
        Sunday    = 10,
        Monday    = 20,
        Tuesday   = 30,
        Wednesday = 40,
        Thursday  = 50,
        Friday    = 60,
        Saturday  = 70
      
    } week;

    week day;

  initial begin

        // Print each weekday name and its value
        for (int i = 0; i < 7; i++) 
          begin

            day = week'(10 + i * 10);

            $display("%s = %0d", day.name(), day);

        end

        $finish;

    end

endmodule