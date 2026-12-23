// § hierBaseKeepsOwnFormal788
// an out-of-body method: `s.len()` over its formal, `this.nm.len()`
package up;
  class K;
    string nm;
    extern function int m(string s);
  endclass
  function int K::m(string s);
    return s.len() + this.nm.len();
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
