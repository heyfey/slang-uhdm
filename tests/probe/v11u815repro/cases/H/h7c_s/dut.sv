module m #(parameter A = 4'd15) (output logic [7:0] o, output logic [7:0] p, output logic [7:0] q);
  localparam B = A + 1; localparam C = A + 4'd1; localparam D = ~A;
  assign o = B; assign p = C; assign q = D;
endmodule
module top; logic [7:0] o[3], p[3], q[3]; for (genvar i = 0; i < 3; i++) begin : g m u(o[i], p[i], q[i]); end defparam g[0].u.A = 6; defparam g[1].u.A = 6; defparam g[2].u.A = 6; endmodule
