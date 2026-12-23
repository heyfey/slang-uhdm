int u1 = 1;
module sub(input a); endmodule
module top(input logic a, int v);
  logic b;
  sub s(.a(imp));
  initial $display(u1, a, v, b);
endmodule
