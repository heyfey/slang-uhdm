module top(output logic [7:0] o);
  enum logic [1:0] {A = 2'd1, B = 2'd2} [1:0][1:0] v;
  assign v[1][0] = A;
  assign v[0][1] = B;
  assign o = v;
endmodule
