module m #(parameter A = 4'd15) (output logic [7:0] o, output logic [7:0] p, output logic [7:0] q);
  localparam B = A + 1; localparam C = A + 4'd1; localparam D = ~A;
  assign o = B; assign p = C; assign q = D;
endmodule
module mid (output logic [7:0] o, p, q); m u(o, p, q); endmodule
module top; logic [7:0] o, p, q, o2, p2, q2; mid x(o, p, q); mid y(o2, p2, q2); defparam y.u.A = 6; endmodule
