module m #(parameter A = 4'd15) (output logic [7:0] o, output logic [7:0] p, output logic [7:0] q);
  localparam B = A + 1; localparam C = A + 4'd1; localparam D = ~A;
  assign o = B; assign p = C; assign q = D;
endmodule
module top; logic [7:0] o[2], p[2], q[2]; m u[1:0](o, p, q); defparam u[0].A = 6; defparam u[1].A = 6; endmodule
