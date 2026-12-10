module top(output logic [3:0] w);
  enum logic [1:0] { A, B } [1:0] e [2];
  assign e[0][0] = A;
  assign w = e[0];
endmodule
