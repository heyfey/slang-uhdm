// § hierBaseKeepsOwnFormal788
// pair of a00: the function is STATIC (no automatic), the base a formal
package up;
  function int h(input string s);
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
