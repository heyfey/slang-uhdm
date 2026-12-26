module top(output logic o);
  enum logic [1:0] {A, B} p;
  assign o = (p == A);
endmodule
