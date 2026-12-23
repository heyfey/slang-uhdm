module top(output logic [1:0] w);
  enum logic { A, B } [1:0] e;
  assign e[0] = A;
  assign w = e;
endmodule
