interface ifc ((* mark *) input logic clk); logic v; modport mp (input clk, output v); endinterface
module leaf (ifc.mp p); assign p.v = p.clk; endmodule
module top (input c); ifc u (.clk(c)); leaf l (.p(u)); endmodule
// residue of § ifaceAnsiPortAttr640
