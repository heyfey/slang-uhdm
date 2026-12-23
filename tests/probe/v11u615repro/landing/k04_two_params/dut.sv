module m #(parameter A = 4, parameter B = 2) (output logic [7:0] o); assign o = 8'd0; endmodule
module top; logic [7:0] o; m #(.A(4'd5), .B(8'h15)) u(o); endmodule
