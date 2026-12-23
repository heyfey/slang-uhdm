module top(output logic [3:0] w);
  enum logic [1:0] { A, B } e;
  assign e = A;
  assign w = e;
endmodule
