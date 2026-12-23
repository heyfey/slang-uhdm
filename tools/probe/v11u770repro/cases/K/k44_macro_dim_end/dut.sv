`define D [3]
package p;
  typedef enum {
    S0,
    S1
  } st_e;
  st_e m`D;
endpackage
module top;
  import p::*;
  st_e s;
endmodule
