interface ifc (input logic clk); (* mark *) logic v; endinterface
module top (input c); ifc u (.clk(c)); endmodule
// residue of § ifaceAnsiPortAttr640
