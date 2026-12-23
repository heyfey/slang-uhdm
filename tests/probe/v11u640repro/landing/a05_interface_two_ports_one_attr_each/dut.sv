interface ifc ((* mark *) input logic clk, (* other = 1 *) input logic rst); logic v; endinterface
module top (input c, input r); ifc u (.clk(c), .rst(r)); endmodule
