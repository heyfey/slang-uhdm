interface ifc #(parameter int W = 4) ((* mark *) input logic [W-1:0] d); logic v; endinterface
module top (input [7:0] c); ifc #(8) u (.d(c)); endmodule
