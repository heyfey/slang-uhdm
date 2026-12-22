// § hierBaseKeepsOwnFormal788
// positions: a member of a class-handle formal on the LEFT of an assignment, and on the right
package up;
  class K;
    int v;
    int w;
  endclass
  function automatic void h(K k);
    k.v = k.w;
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
