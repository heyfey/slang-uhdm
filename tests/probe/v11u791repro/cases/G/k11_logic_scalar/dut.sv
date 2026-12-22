// v11u791 grid G: k11_logic_scalar
package up;
  typedef logic bs_t;
  class P;
    bs_t m_bits;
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
