// § hierBaseKeepsOwnFormal788
// a class handle formal: the base of `s.v` binds b's own `s`
package up;
  class K;
    int v;
  endclass
  function automatic int h(K s);
    return s.v;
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
