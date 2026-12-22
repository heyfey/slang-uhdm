// § hierBaseKeepsOwnFormal788
// the base `q` binds b's own formal; the later member `n`, resolved to the
// formal of its name, keeps the provider's
package up;
  class K;
    int n;
  endclass
  function automatic int h(K q, int n);
    return q.n;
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
