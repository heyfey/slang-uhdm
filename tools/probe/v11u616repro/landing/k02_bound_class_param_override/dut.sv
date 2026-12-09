class C #(int W = 8);
  typedef logic [W-1:0] T;
endclass
class U;
  C#(4)::T x;
endclass
module top;
endmodule
