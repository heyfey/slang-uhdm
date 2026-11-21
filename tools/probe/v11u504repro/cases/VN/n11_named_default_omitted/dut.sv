// v11u504 VN/n11_named_default_omitted: attack grid of pass 504.
package p;
  function int f (int a, int b = 2); return a - b; endfunction
  function int c (int x); return f(.a(x)); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
