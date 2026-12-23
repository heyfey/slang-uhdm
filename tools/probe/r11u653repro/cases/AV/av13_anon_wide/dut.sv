module top(output logic [71:0] w);
  enum logic [71:0] { A = 72'h1_0000_0000_0000_0000, B = 72'h3 } e;
  assign e = B;
  assign w = e;
endmodule
