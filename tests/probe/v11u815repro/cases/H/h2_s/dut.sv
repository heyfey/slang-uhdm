module m #(parameter A = 4'd15) (output logic [7:0] o, output logic [7:0] p, output logic [7:0] q);
  localparam B = A + 1; localparam C = A + 4'd1; localparam D = ~A;
  assign o = B; assign p = C; assign q = D;
endmodule
module top; logic [7:0] o, p, q; if (1) begin : g m u(o, p, q); end defparam g.u.A = 6; endmodule
