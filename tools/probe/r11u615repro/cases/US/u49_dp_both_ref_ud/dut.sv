module m #(parameter A = 4) (output logic [7:0] o); localparam B = 1; assign o = 8'd0; endmodule
module top; localparam P = 'd5; logic [7:0] o; m #(.A(3)) u(o); defparam u.A = P; endmodule
