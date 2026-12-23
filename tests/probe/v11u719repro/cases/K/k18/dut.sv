class C;
  typedef struct { real r; bit [7:0] data; } T;
  function void g(input T b);
  endfunction
  function void f(input T a);
  endfunction
endclass
class D extends C;
  function void h(input T c);
  endfunction
endclass
module top;
  C c0;
  D d0;
endmodule
