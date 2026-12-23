// § hierBaseKeepsOwnFormal788
// the base of `x.name()` is an enum formal
package up;
  typedef enum {RED, GREEN} col_t;
  function automatic string h(col_t x);
    return x.name();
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
