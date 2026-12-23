// v11u791 grid G: p03_const
package up;
  typedef bit signed [7:0] bs_t;
  class P;
    const bs_t m_bits = 1;
  endclass
endpackage
package t;
  import up::*;
  function automatic void f(P h);
  endfunction
endpackage
module top;
  import up::*;
  import t::*;
endmodule
