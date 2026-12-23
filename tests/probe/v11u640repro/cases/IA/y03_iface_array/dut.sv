interface ifc ((* mark *) input logic clk); logic v; endinterface
module top (input c); ifc u [2] (.clk(c)); endmodule
