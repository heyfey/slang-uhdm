// v11u504 VN/n28_named_oob_method: attack grid of pass 504.
package p;
  class K; extern function int m (int x, int y); endclass
  function int f (int a, int b); return a - b; endfunction
  function int K::m (int x, int y); return f(.b(y), .a(x)); endfunction
endpackage
module top; int r; initial begin p::K k; k = new; r = k.m(1, 2); end endmodule
