// file-scope functions around a DPI import: source order
function int f1(int y); return y; endfunction
import "DPI-C" function void cv(int a);
function int f2(int y); return y; endfunction
module top;
  int r;
  initial begin cv(1); r = f1(2) + f2(3); end
endmodule
