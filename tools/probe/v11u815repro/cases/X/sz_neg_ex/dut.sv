module m #(parameter A = 4'd15) (output logic [7:0] o);
  localparam B = ~A; assign o = B;
endmodule
module top; localparam P = 5; logic [7:0] o; m u(o); defparam u.A = P + 1; endmodule
