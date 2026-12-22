// § hierBaseKeepsOwnFormal788
// boundary: a plain (not dotted) read of the formal in b's copy
package up;
  function automatic int h(string s);
    return s == "x";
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
