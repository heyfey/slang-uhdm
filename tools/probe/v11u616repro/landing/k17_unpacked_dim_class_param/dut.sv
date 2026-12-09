class C;
  localparam int N = 4;
  typedef bit [7:0] T;
endclass
class U;
  C::T x [C::N];
endclass
module top;
endmodule
