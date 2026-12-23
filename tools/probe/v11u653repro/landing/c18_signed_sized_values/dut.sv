module top(output logic [7:0] o);
  enum logic [1:0] {A = 2'sd1, B = 2'sd0} [3:0] v;
  assign v[0] = A;
  assign v[1] = B;
  assign o = v;
endmodule
