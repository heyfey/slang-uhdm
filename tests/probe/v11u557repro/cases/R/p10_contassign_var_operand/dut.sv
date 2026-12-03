module top(input int x);
  typedef struct { int a, b; } S;
  S s;
  assign s = '{2{x}};
endmodule
