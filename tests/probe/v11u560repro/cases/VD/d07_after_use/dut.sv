module top;
  int r;
  initial r = uf(1);
endmodule
import "DPI-C" function int uf(int a);
function int g(int a); return uf(a); endfunction
