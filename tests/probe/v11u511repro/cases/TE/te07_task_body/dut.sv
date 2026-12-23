module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u x; logic [7:0] d;
  task automatic set(input logic [7:0] v); x = tagged b v; endtask
  initial set(d);
endmodule
