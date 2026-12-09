package p;
localparam int W = 8;
class C;
  typedef logic [W-1:0] T;
endclass
class U;
  C::T x;
endclass
endpackage
