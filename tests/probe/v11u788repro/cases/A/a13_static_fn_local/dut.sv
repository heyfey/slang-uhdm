// § hierBaseKeepsOwnFormal788
// pair of a10: the function is STATIC, the base a body local
package up;
  function int h();
    string s;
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
