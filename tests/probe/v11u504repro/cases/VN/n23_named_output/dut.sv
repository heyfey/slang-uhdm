// v11u504 VN/n23_named_output: attack grid of pass 504.
package p;
  function int f (input int a, output int o); o = a; return a - 1; endfunction
  function int c (int x); int q; return f(.o(q), .a(x)); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
