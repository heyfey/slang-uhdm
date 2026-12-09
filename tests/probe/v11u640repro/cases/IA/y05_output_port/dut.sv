interface ifc (input logic clk, (* mark *) output logic o); assign o = clk; endinterface
module top (input c, output d); ifc u (.clk(c), .o(d)); endmodule
