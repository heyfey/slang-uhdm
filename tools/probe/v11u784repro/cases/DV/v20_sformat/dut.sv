// pass 784 verifier grid DV: the callee's body is `$swrite(s, "%0d", a); return a;` (a string formatting task)
package q;
  string s;
  function int f(int a); $swrite(s, "%0d", a); return a; endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
