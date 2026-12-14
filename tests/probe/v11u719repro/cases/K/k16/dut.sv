class C;
  typedef struct { real r; bit [7:0] data; } T;
  function void f(input T a);
    T loc;
  endfunction
endclass
module top;
  C::T v;
endmodule
