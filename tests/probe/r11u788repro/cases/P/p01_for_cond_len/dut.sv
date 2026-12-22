// § hierBaseKeepsOwnFormal788
// b reaches up's h only through a: `s.len()` in a for condition binds b's own `s`
package up;
  function automatic int h(string s);
    int n;
    for (int i = 0; i < s.len(); i++) n++;
    return n;
  endfunction
endpackage
package a;
  import up::*;
endpackage
package b;
  import a::*;
endpackage
module top;
  import b::*;
endmodule
