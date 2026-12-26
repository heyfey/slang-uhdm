module top(input enum logic [1:0] {A, B} p, q, output logic o);
  assign o = (p == A) && (q == B);
endmodule
