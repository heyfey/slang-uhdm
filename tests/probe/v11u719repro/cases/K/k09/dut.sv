class C #(parameter p = 4);
  typedef struct { real r; bit [p-1:0] data; } T;
  function void f(input T a);
  endfunction
endclass
module top;
  C #(4) x;
  C #(8) y;
endmodule
