module top(output logic [3:0] w);
  enum logic [1:0] { A, B } [0:1] e;
  assign e[0] = A;
  assign w = e;
endmodule
