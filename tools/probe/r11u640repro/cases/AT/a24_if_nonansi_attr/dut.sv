interface ifc (clk); (* mark *) input logic clk; logic v; endinterface
module top (input c); ifc u (.clk(c)); endmodule
// residue of § ifaceAnsiPortAttr640
