interface ifc #(parameter A = 4); logic [7:0] v; endinterface
module top; ifc #(.A(4'd5)) u(); endmodule
