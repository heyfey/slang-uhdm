module top(output logic [3:0] w);
  enum logic [3:0] { A = 'h3, B = 'd9 } e;
  assign e = B;
  assign w = e;
endmodule
