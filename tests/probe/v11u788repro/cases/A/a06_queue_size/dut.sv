// § hierBaseKeepsOwnFormal788
// the base of `q.size()` is a queue formal
package up;
  function automatic int h(int q[$]);
    return q.size();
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
