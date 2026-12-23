interface ci(input logic clk); logic v; clocking cb @(posedge clk); input v; endclocking endinterface
module a(ci p); logic r; always @(p.cb) r = p.cb.v; endmodule
module top; endmodule
