module m #(parameter A = 4) (output logic [A-1:0] o); assign o = '0; endmodule
module top; logic [4:0] o; m #(.A(4'd5)) u(o); endmodule
