package p;
  typedef struct { int a, b, c; } S;
  localparam S Q = '{3{2}};
endpackage
module top(output int y);
  assign y = p::Q.c;
endmodule
