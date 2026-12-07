module m #(parameter signed A = 4) (output logic [7:0] o); assign o = 8'd0; endmodule
module top; logic [7:0] o; m #(.A(4'd5)) u(o); endmodule
