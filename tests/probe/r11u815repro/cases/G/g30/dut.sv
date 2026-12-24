module m #(parameter A = 4'd15, parameter X = 4'd1) (output logic [7:0] o); localparam B = A + X; assign o = B; endmodule
module top; logic [7:0] o; m u(o); defparam u.A = 6; endmodule
