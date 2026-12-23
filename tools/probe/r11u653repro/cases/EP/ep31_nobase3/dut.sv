module top(output logic [95:0] w);
  enum { A, B, C } [2:0] e;
  assign e[0] = A;
  assign e[1] = C;
  assign w = e;
endmodule
