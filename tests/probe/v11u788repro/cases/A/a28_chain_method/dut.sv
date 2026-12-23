// § hierBaseKeepsOwnFormal788
// a later member that is itself a method call: `k.nm.len()`, beside `k.v`
package up;
  class K;
    int v;
    string nm;
  endclass
  function automatic int h(K k);
    return k.nm.len() + k.v;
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
