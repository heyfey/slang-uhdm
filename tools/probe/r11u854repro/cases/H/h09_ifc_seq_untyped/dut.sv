interface ifc(input logic clk, a, b);
  sequence s(x, untyped y);
    x ##1 y;
  endsequence
  c1: cover property (@(posedge clk) s(a, b));
endinterface

module top(input logic clk, a, b);
  ifc u(clk, a, b);
endmodule
