module ts();
  
  typedef struct{
    
    int id;
    string name;
    int age;
    
  }amp_student;
  
  
  initial begin
    
    amp_student s1;
    
    s1 = '{id: 1, name: "Dhanush", age: 25};
    
    $display("ID = %0d",s1.id);
    $display("Name = %s",s1.name);
    $display("Age = %0d",s1.age);
    
  end
  
endmodule
