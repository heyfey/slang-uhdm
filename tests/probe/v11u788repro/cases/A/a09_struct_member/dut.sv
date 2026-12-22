// § hierBaseKeepsOwnFormal788
// the base of `x.f` is a struct formal
package up;
  typedef struct packed {logic [3:0] f; logic g;} st_t;
  function automatic logic [3:0] h(st_t x);
    return x.f;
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
