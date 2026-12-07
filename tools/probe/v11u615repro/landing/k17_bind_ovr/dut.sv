module m #(parameter A = 4) (output logic [7:0] o); localparam B = 1; assign o = 8'd0; endmodule
module tgt; endmodule
module top; logic [7:0] o; tgt t(); bind tgt m #(.A(4'd5)) u(top.o); endmodule
