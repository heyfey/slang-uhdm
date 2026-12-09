interface ifc ((* mark *) input logic clk); logic v; endinterface
module top (input c); if (1) begin : g ifc u (.clk(c)); end endmodule
