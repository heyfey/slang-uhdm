module m #(parameter A = 4, localparam B = A * 2) (output logic [7:0] o); assign o = B; endmodule
module top; logic [7:0] o; m #(.A(4'd5)) u(o); endmodule
