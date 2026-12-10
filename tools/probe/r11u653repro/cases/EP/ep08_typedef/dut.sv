module top(output logic [3:0] w);
  typedef enum logic [1:0] { A, B } [1:0] t;
  t e;
  assign e[0] = A;
  assign w = e;
endmodule
