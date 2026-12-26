module top(p, o);
  input enum logic [1:0] {A, B} p;
  output logic o;
  assign o = (p == A);
endmodule
