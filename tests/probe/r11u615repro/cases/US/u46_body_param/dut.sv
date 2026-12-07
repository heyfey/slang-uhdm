module m (output logic [7:0] o); parameter A = 4; assign o = 8'd0; endmodule
module top; logic [7:0] o; m #(.A(4'd5)) u(o); endmodule
