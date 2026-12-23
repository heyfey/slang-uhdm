package p;
  typedef enum logic [1:0] { A, B } e_t;
endpackage
module top import p::*; (output logic [3:0] w);
  assign w[1:0] = B;
endmodule
