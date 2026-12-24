module m #(parameter A = 4'd15) (output logic [7:0] o);
  localparam B = A + 1; logic [B-1:0] w; assign w = '1; assign o = w;
endmodule
module top; logic [7:0] o; m u(o); defparam u.A = 6; endmodule
