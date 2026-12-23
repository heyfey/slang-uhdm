// § unitPortDimBind580 — control outside the law
parameter int N = 2;
module top(input int x, output int b);
  int t [N];
  assign t[0] = x;
  assign t[1] = x;
  assign b = t[1];
endmodule
