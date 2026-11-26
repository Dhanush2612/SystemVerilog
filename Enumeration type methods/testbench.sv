module tb;

  // Define enum for Ampere Students
    typedef enum {
        STUDENT1,
        STUDENT2,
        STUDENT3,
        STUDENT4,
        STUDENT5
    } Ampere_Students;

    Ampere_Students student;

    initial begin

        // first()
        student = student.first();
      	$display("First = %s", student.name());

        // last()
        student = student.last();
     	 $display("Last = %s", student.name());

        // prev()
        student = student.prev();
    	  $display("Prev = %s", student.name());

        // prev(N)
        student = student.prev(2);
     	 $display("Prev(2) = %s", student.name());

        // next()
        student = student.next();
    	  $display("Next = %s", student.name());

        // next(N)
        student = student.next(2);
     	 $display("Next(2) = %s", student.name());

        // num()
     	 $display("Number = %0d", student.num());

    	// name()
      	 $display("Name = %s", student.name());

    end

endmodule