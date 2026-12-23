module top(output logic [3:0] w);
  enum logic [1:0] { A = 3, B = 1 } [1:0] e;
  assign e[0] = A;
  assign e[1] = B;
  assign w = e;
endmodule
