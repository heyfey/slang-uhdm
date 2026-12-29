module top(input logic clk, a, b);
  sequence s(event e, logic y);
    @(e) y;
  endsequence
  a1: assert property (s(posedge clk, b));
endmodule
