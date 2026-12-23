interface ifc ((* mark *) input logic clk); logic v; endinterface
interface outer (input logic c); ifc u (.clk(c)); endinterface
module top (input c); outer o (.c(c)); endmodule
