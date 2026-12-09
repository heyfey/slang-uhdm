interface ifc ((* k1 *) (* k2 *) input logic clk); logic v; endinterface
module top (input c); ifc u (.clk(c)); endmodule
