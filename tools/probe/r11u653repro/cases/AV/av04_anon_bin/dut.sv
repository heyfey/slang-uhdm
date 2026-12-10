module top(output logic [3:0] w);
  enum logic [3:0] { A = 4'b1010, B = 4'o7 } e;
  assign e = B;
  assign w = e;
endmodule
