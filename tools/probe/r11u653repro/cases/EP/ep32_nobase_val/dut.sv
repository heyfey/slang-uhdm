module top(output logic [63:0] w);
  enum { A = 3, B = 5 } [1:0] e;
  assign e[0] = A;
  assign w = e;
endmodule
