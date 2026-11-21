// r11u504 FS: a kept call under $sformatf in a package return.
package p;
  function int f (int a); return a - 1; endfunction
  function string c (int x); return $sformatf("%0d", f(x)); endfunction
endpackage
module top; string r; initial r = p::c(1); endmodule
