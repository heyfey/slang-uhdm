// § hierBaseKeepsOwnFormal788
// b reaches up's h only through a: the base of `s.len()` binds b's own `s`
package up;
  function automatic int h(string s);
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
