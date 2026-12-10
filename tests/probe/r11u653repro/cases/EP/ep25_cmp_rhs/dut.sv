module top(output logic w);
  enum logic [1:0] { A, B } [1:0] e;
  assign e = '0;
  assign w = (e[0] == B);
endmodule
