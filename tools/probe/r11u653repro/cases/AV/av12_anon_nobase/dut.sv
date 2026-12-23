module top(output logic [31:0] w);
  enum { A = 32'h3c, B = 'h1 } e;
  assign e = A;
  assign w = e;
endmodule
