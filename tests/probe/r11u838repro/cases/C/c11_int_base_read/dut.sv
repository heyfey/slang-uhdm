module top(input enum int {A, B} p, output logic o);
  assign o = (p == B);
endmodule
