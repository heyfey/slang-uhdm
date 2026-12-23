module m #(parameter A = 4) (output logic [7:0] o); localparam B = 1; assign o = 8'd0; endmodule
module top; localparam K = 4'd2; logic [7:0] o; m #(.A(K)) u(o); endmodule
