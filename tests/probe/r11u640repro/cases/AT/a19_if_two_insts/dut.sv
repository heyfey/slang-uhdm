interface ifc ((* mark *) input logic clk); logic v; endinterface
module top (input c); ifc u (.clk(c)); ifc w (.clk(c)); endmodule
