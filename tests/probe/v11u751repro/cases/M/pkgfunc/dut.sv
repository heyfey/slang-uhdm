`define PF(n) function int n(); return 1; endfunction
package p;
  function int f1(); return 0; endfunction
  `PF(f2)
  function int f3(); return 3; endfunction
endpackage
module top; endmodule
