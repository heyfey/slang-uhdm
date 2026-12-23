class C;
  typedef struct { real r; bit [7:0] data; } T;
  function void f(input T a);
  endfunction
  extern function void g(input T b);
endclass
function void C::g(input T b);
endfunction
module top;
endmodule
