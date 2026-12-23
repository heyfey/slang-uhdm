// § hierBaseKeepsOwnFormal788
// the base of `s.len()` is an input formal with a DEFAULT
package up;
  function automatic int h(input string s = "xy");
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
