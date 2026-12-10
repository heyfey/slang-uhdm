module top(output logic [7:0] w);
  enum logic [3:0] { A = 4'b10x0, B = 4'h1 } [1:0] e;
  assign e[0] = A;
  assign e[1] = B;
  assign w = e;
endmodule
