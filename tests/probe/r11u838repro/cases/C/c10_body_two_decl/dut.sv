module top(output logic o);
  enum logic [1:0] {A, B} p, q;
  assign o = (q == B);
endmodule
