interface ifc (input logic clk, (* mark *) input logic rst); logic v; endinterface
module top (input c, input r); ifc u (.clk(c), .rst(r)); endmodule
