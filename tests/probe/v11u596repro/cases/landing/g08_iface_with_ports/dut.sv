interface bus(input logic clk); logic [7:0] d; logic v; endinterface
module a(interface p); always_ff @(posedge p.clk) p.v <= 1'b1; endmodule
module top; logic clk; bus i(clk); a u(.p(i)); endmodule
