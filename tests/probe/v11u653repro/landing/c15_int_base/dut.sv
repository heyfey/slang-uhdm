module top(output logic [7:0] o);
  enum int {A, B} [1:0] v;
  assign v[0] = A;
  assign v[1] = B;
  assign o = v[0][7:0];
endmodule
