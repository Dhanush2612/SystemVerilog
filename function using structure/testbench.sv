module tb;

  typedef struct{
    
        int mark1;
        int mark2;
        int mark3;
    
    } student;

    function int percentage(student s);
      
        percentage = (s.mark1 + s.mark2 + s.mark3) / 3;
      
    endfunction

    initial begin
      
        student s1;

        s1 = '{mark1: 80, mark2: 70, mark3: 90};

        $display("Mark1 = %0d", s1.mark1);
        $display("Mark2 = %0d", s1.mark2);
        $display("Mark3 = %0d", s1.mark3);
        $display("Percentage = %0d", percentage(s1));
      
    end

endmodule