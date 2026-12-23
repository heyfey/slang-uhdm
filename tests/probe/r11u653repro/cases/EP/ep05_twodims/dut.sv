module top(output logic [11:0] w);
  enum logic [1:0] { A, B } [1:0][2:0] e;
  assign e[0][0] = A;
  assign w = e;
endmodule
