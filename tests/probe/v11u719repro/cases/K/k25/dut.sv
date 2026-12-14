interface ifc;
class C;
  typedef struct { real r; bit [7:0] data; } T;
  function void f(input T a);
  endfunction
endclass
endinterface
module top;
  ifc i();
endmodule
