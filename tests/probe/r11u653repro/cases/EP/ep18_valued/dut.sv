module top(output logic [3:0] w);
  enum logic [1:0] { A = 2'd1, B = 2'd2 } [1:0] e;
  assign e[0] = A;
  assign w = e;
endmodule
