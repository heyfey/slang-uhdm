class C;
  typedef struct { real r; bit [7:0] data; } T;
  function void f(input T a);
  endfunction
endclass
module top;
  C::T v;
  initial v.r = 1.0;
endmodule
