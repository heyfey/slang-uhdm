// § hierBaseKeepsOwnFormal788
// the base of `s.len()` is a CONST REF formal (no write to it)
package up;
  function automatic int h(const ref string s);
    int x;
    x = 1;
    return s.len();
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
