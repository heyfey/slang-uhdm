module top(output logic [5:0] w);
  enum logic [1:0] { A = 2'd2, B, C = 'd0 } [2:0] e;
  assign e[0] = A;
  assign e[1] = B;
  assign e[2] = C;
  assign w = e;
endmodule
