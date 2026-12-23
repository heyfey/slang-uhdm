import "DPI-C" function int uf(int a);
import "DPI-C" pure function int up(int a);
class K;
  function int get(int a); return up(a) + uf(a); endfunction
endclass
module top;
  K k;
  int r;
  initial begin k = new; r = k.get(1); end
endmodule
