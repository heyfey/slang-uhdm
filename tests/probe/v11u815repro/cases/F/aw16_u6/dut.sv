module m #(parameter A = 4'd15) (output logic [7:0] o);
  localparam B = A + 1; logic [15:0] o2; assign o2 = B; assign o = o2[7:0];
endmodule
module top; logic [7:0] o; m u(o); defparam u.A = 6; endmodule
