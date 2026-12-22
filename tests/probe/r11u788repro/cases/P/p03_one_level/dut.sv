// § hierBaseKeepsOwnFormal788
// boundary: no package reaches up through a provider (b imports nothing)
package up;
  function automatic int h(string s);
    return s.len();
  endfunction
endpackage
package a;
  import up::*;
endpackage
package b;
endpackage
module top;
  import b::*;
endmodule
