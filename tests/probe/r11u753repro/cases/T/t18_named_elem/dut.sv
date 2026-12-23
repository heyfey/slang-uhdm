package p;
  typedef int my_t;
  task t();
    int x;
    begin
      typedef my_t x_t[$];
      x = 1;
    end
  endtask
endpackage
module top; endmodule
