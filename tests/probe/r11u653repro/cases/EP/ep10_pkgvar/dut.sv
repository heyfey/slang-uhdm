package p;
  enum logic [1:0] { A, B } [1:0] e;
endpackage
module top(output logic [3:0] w);
  assign w = p::e;
endmodule
