package p;
localparam int W = 4;
class C;
  typedef enum logic [W-1:0] { A, B } T;
endclass
class U;
  C::T x;
endclass
endpackage
