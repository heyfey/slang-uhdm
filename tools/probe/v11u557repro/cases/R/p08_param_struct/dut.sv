module top(output int y);
  typedef struct { int a, b; } S;
  parameter S P = '{2{6}};
  assign y = P.a;
endmodule
