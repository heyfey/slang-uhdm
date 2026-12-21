`define T st_e
package p;
  typedef enum {
    S0,
    S1
  } st_e;
  `T m[3];
endpackage
module top;
  import p::*;
  st_e s;
endmodule
