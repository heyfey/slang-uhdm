module top(output logic [3:0] w);
  enum logic [1:0] { A, B } [1:0] e;
  assign e = {A, B};
  assign w = e;
endmodule
