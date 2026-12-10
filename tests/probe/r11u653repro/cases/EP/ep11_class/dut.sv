class C;
  enum logic [1:0] { A, B } [1:0] e;
endclass
module top(output logic [3:0] w);
  C c;
  assign w = 0;
endmodule
