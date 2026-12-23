module top(output logic [7:0] o);
  enum logic [1:0] {A = 2'd1, B = 2'd2} [3:0] v, w;
  assign v[0] = A;
  assign w[1] = B;
  assign o = v ^ w;
endmodule
