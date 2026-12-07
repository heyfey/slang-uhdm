module m #(parameter A = 4) (output logic [7:0] o); localparam B = 1; assign o = 8'd0; endmodule
module top; logic [7:0] o; m #(.A(40'd4294967296)) u(o); endmodule
