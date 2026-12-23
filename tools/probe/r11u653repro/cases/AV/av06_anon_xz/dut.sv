module top(output logic [3:0] w);
  enum logic [3:0] { A = 4'b10x0, B = 4'h1 } e;
  assign e = B;
  assign w = e;
endmodule
