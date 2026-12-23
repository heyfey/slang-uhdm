package p;
  typedef enum {
    S0,
    S1
  } st_e;
  st_e m[$];
  class base;
  endclass
endpackage
import p::*;
class env extends base;
  st_e e;
endclass
module top;
  import p::*;
  st_e s;
  env x = new;
endmodule
