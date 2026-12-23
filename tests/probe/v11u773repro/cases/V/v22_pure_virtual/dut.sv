package p;
  typedef enum {
    A0,
    A1
  } e_t;
  parameter e_t P = A1;
  virtual class c;
    pure virtual function void f(e_t d);
  endclass
endpackage
module top;
  import p::*;
  c x;
endmodule
