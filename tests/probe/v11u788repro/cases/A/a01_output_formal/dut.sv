// § hierBaseKeepsOwnFormal788
// the base of `s.len()` is an OUTPUT formal (a01..a05 differ from a00 in the direction alone)
package up;
  function automatic int h(output string s);
    s = "ab";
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
