// § hierBaseKeepsOwnFormal788
// boundary: the path's base is a bit select `q[n]`, not a reference; the
// member `n` keeps the provider's formal
package up;
  class K;
    int n;
  endclass
  function automatic int h(K q[], int n);
    return q[n].n;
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
