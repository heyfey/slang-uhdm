interface ifc #(parameter A = 4) (); logic [7:0] x; endinterface
module top; ifc #(.A(4'd5)) i(); endmodule
