package p;
  typedef enum {
    S0,
    S1
  } st_e;
  function void f();
    st_e m[$];
  endfunction
endpackage
module top;
  import p::*;
  st_e s;
endmodule
