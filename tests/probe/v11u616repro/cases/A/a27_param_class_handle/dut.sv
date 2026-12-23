class D #(int W = 1);
  logic [W-1:0] k;
endclass
class C;
  typedef D#(4) T;
endclass
class U;
  C::T x;
endclass
module top;
endmodule
