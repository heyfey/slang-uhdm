// r11u504 FL: the returned formal's actual is named like ANOTHER formal of the callee.
package p;
  function int f (int a, int b); return a; endfunction
  function int c (int b, int y); return f(b, y); endfunction
endpackage
module top; int r; initial r = p::c(1, 2); endmodule
