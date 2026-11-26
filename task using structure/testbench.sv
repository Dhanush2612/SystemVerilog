module tb;

  typedef struct{
    
        int id;
        string name;
        int age;
    
    } student;

    task display(student s);
      
        $display("ID = %0d", s.id);
        $display("Name = %s", s.name);
        $display("Age = %0d", s.age);
      
    endtask

    initial begin
      
        student s1;

        s1 = '{id: 1, name: "Dhanush", age: 25};

        display(s1);
      
    end

endmodule