package p;
  typedef enum {
    S0,
    S1
  } st_e;
  st_e m[$];
endpackage
module top;
  import p::*;
  for (genvar i = 0; i < 3; i++) begin : g
    st_e s;
  end
endmodule
