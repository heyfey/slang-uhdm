`define N 3
package p;
  typedef enum {
    S0,
    S1
  } st_e;
  st_e m[`N];
endpackage
module top;
  import p::*;
  st_e s;
endmodule
