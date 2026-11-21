package p;
  typedef enum { A, B, C, D } e_t;
  parameter e_t P = C;
endpackage
import p::*;
module top (output logic [31:0] o);
  assign o = P;
endmodule
