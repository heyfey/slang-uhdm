module top(output logic [15:0] w);
  enum logic [7:0] { A = 8'h3c, B = 8'h11 } [1:0] e;
  assign e[0] = A;
  assign e[1] = B;
  assign w = e;
endmodule
