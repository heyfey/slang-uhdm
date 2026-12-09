interface ifc ((* mark *) input logic [3:0] d); logic v; endinterface
module top (input [3:0] c); ifc u (.d(c)); endmodule
