module top(output logic [63:0] w);
  enum int { A, B } [1:0] e;
  assign e[0] = A;
  assign e[1] = B;
  assign w = e;
endmodule
