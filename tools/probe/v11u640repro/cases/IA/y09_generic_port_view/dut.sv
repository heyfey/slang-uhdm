interface ifc ((* mark *) input logic clk); logic v; endinterface
module leaf (ifc p); endmodule
module top (input c); ifc u (.clk(c)); leaf l (.p(u)); endmodule
