module top(output logic [7:0] o);
  enum logic [1:0] {C = 2'd0, D = 2'd3} [3:0] u;
  assign u[2] = D;
  enum logic [1:0] {A = 2'd1, B = 2'd2} [3:0] v;
  assign v[0] = A;
  assign v[1] = B;
  assign o = v ^ u;
endmodule
