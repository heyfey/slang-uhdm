interface bi; logic v; logic w; modport agent(input v, output w); endinterface
module a(input logic clk, bi.agent p);
  logic r;
  always_ff @(posedge clk) r <= p.v;
endmodule
module top; endmodule
