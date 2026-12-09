interface ifc ((* m1 *) input logic clk, (* m2 = 1 *) input logic rst); logic v; endinterface
module top (input c, r); ifc u (.clk(c), .rst(r)); endmodule
