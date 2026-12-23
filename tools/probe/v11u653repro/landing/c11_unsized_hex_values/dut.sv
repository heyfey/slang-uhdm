module top(output logic [7:0] o);
  enum logic [1:0] {A = 'h1, B = 'h2} [3:0] v;
  assign v[0] = A;
  assign v[1] = B;
  assign o = v;
endmodule
