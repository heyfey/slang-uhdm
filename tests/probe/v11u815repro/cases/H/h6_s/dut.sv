module m #(parameter A = 4'd15) (output logic [7:0] o, output logic [7:0] p, output logic [7:0] q);
  localparam B = A + 1; localparam C = A + 4'd1; localparam D = ~A;
  assign o = B; assign p = C; assign q = D;
endmodule
module top; logic [7:0] o1, p1, q1, o2, p2, q2; m u1(o1, p1, q1); m u2(o2, p2, q2); defparam u2.A = 6; endmodule
