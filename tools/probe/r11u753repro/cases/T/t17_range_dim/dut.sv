package p;
  typedef int my_t;
  task t();
    int x;
    begin
      typedef int r_t[0:3];
      x = 1;
    end
  endtask
endpackage
module top; endmodule
