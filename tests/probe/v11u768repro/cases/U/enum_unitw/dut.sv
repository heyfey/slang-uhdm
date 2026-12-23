package p;
  typedef enum {A, B} e_t;
  parameter e_t E0 = B;
  parameter e_t E1 = E0;
  parameter e_t E2 = E1;
endpackage
import p::*;
module top;
  localparam int L = E2;
endmodule
