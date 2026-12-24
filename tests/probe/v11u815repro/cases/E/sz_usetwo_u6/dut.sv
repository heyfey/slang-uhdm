module m #(parameter A = 4'd15) (output logic [7:0] o);
  localparam B = A + 1; logic [7:0] o2; assign o2 = B; assign o = B;
endmodule
module top; localparam P = 5; logic [7:0] o; m u(o); defparam u.A = 6; endmodule
