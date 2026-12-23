module top #(parameter N = 2) (output logic [3:0] w);
  enum logic [1:0] { A, B } [N-1:0] e;
  assign e[0] = A;
  assign w = e;
endmodule
