module c(output logic [3:0] w);
  enum logic [1:0] { A, B } [1:0] e;
  assign e[0] = A;
  assign e[1] = B;
  assign w = e;
endmodule
module top(output logic [3:0] w, output logic [3:0] v);
  c u1(.w(w));
  c u2(.w(v));
endmodule
