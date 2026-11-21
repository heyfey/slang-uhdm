// v11u504 VN/n19_named_import_user: attack grid of pass 504.
package p;
  function int f (int a, int b); return a - b; endfunction
  function int c (int x, int y); return f(.b(y), .a(x)); endfunction
endpackage
module top; import p::*; int r; initial r = c(1, 2); endmodule
