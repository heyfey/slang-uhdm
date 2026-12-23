package p;
  typedef enum {
    S0,
    S1
  } st_e;
endpackage
package q;
  import p::*;
  st_e m[$];
endpackage
module top;
  import p::*;
  import q::*;
  st_e s;
endmodule
