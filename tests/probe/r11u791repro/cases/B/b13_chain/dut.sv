// a class property typed by a package typedef; a chain: t imports up, u imports t and holds the formal by scope
package up;
  typedef bit signed [7:0] bs_t;
  class P;
    bs_t m_bits;
  endclass
endpackage
package t;
  import up::*;
endpackage
package u;
  import t::*;
  function automatic void f(up::P h);
  endfunction
endpackage
module top;
  import up::*;
  import t::*;
  import u::*;
endmodule
