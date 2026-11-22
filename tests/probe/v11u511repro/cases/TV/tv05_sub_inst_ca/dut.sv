module sub(input logic [7:0] d);
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u x;
  assign x = tagged b d;
endmodule
module top;
  logic [7:0] d;
  sub s1(.d(d));
endmodule
