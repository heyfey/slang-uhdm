module top(output logic [3:0] w);
  enum logic [1:0] { A = 2'b01, B = 2'b10 } [1:0] e;
  assign e[0] = A;
  assign w = e;
endmodule
