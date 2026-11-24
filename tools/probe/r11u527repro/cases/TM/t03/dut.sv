interface bi #(parameter W = 2); logic [W-1:0] v; modport agent(input v); endinterface
module a #(parameter N = 1) (input logic clk, bi.agent p, bi.agent q [N]);
  logic [1:0] r;
  always_ff @(posedge clk) r <= p.v;
endmodule
module top; endmodule
