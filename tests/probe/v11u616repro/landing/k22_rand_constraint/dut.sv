virtual class C;
  typedef bit [3:0] T;
endclass
class U;
  rand C::T x;
  constraint c { x < 4; }
endclass
module top;
endmodule
