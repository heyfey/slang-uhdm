module top(output enum logic [1:0] { A, B } [1:0] e);
  assign e[0] = A;
  assign e[1] = B;
endmodule
