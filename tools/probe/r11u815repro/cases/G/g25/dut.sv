module m #(parameter A = 4'd15) (output logic [7:0] o); localparam B = A + 4'd1; assign o = B; endmodule
module s; defparam top.u.A = 6; endmodule
module top; logic [7:0] o; m u(o); s s0(); endmodule
