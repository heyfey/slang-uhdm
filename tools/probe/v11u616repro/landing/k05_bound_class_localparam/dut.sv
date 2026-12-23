class C;
  localparam int W = 8;
  typedef logic [W-1:0] T;
endclass
class U;
  C::T x;
endclass
module top;
endmodule
