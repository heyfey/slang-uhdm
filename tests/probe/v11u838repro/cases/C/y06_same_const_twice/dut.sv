module top(input enum logic [1:0] {A, B} p, output logic o, output logic q);
  assign o = (p == A);
  assign q = (p != A);
endmodule
