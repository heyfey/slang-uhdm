module m #(parameter A = 4'd15) (output logic [7:0] o); localparam B = A + 1; assign o = B; endmodule
module top; logic [7:0] o, o2; m u1(o); m u2(o2); defparam u2.A = 6; endmodule
