package p;
  typedef enum {
    S0,
    S1
  } st_e;
  st_e m[$];
endpackage
interface top;
  import p::*;
  st_e s;
endinterface
