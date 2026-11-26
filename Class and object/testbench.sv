// Code your testbench here
// or browse Examples

class student;
  
  int id;
  string sname;
  int marks;
  
endclass

module tb;
  
initial begin
  
  student s1;
  s1=new();
  
  s1.id = 01;
  s1.sname = "Dhanush";
  s1.marks = 262;
  
  $display("Student ID = %0d, Student name = %s, Student Marks = %0d",s1.id,s1.sname,s1.marks); 
  
end
  
endmodule
  
