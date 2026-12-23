interface ifc ((* mark *) input logic clk, rst); logic v; endinterface
module top (input c, r); ifc u (.clk(c), .rst(r)); endmodule
