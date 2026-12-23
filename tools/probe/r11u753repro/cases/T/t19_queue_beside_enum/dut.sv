package p;
  typedef int my_t;
  task t();
    int x;
    begin
      typedef bit q_t[$]; typedef enum {A, B} e_t;
      x = 1;
    end
  endtask
endpackage
module top; endmodule
