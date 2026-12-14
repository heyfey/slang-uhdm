class C;
  typedef struct { real r; bit [7:0] data; } T;
  function void f(input T a);
  endfunction
endclass
module top;
  function automatic void g(input C::T b);
  endfunction
endmodule
