module top(input enum {A, B} p, output logic o);
  assign o = (p == B);
endmodule
