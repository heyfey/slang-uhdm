// § hierBaseKeepsOwnFormal788
// the base of `s.len()` is a PACKAGE variable
package up;
  string s;
  function automatic int h();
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
