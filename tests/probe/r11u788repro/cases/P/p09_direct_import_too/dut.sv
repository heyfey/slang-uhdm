// § hierBaseKeepsOwnFormal788
// boundary: b imports up itself first, so no provider (pass 476's first-wins)
package up;
  function automatic int h(string s);
    return s.len();
  endfunction
endpackage
package a;
  import up::*;
endpackage
package b;
  import up::*;
  import a::*;
endpackage
module top;
  import b::*;
endmodule
