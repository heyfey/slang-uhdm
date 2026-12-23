class C;
  typedef struct { real r; bit [7:0] data; } T;
  T held;
  function void f(input T a = held);
  endfunction
endclass
module top;
  C c0 = new;
endmodule
