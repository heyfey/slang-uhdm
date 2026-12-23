interface bi; logic v; endinterface
module a(bi p, input logic clk);
  logic q;
  always_ff @(posedge clk) q <= ~q;
endmodule
module top; logic t; endmodule
