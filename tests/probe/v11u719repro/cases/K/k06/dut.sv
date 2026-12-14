class C;
  typedef struct { real r; bit [7:0] data; } T;
  function void f(input T a);
  endfunction
endclass
class D extends C;
  function void g(input T b);
  endfunction
endclass
module top;
endmodule
