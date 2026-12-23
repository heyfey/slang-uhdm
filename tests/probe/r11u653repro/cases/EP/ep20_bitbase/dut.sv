module top(output logic [3:0] w);
  enum bit [1:0] { A, B } [1:0] e;
  assign e[0] = A;
  assign w = e;
endmodule
