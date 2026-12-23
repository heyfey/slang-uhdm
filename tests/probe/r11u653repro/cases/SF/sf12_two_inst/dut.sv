module c(output logic [3:0] w);
  typedef enum logic [1:0] { A, B } e_t;
  assign w[1:0] = B;
endmodule
module top(output logic [3:0] w, output logic [3:0] v);
  c u1(.w(w));
  c u2(.w(v));
endmodule
