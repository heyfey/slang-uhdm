// v11u791 grid G: q04_derived_same_pkg
package up;
  typedef bit signed [7:0] bs_t;
  class P;
    bs_t m_bits;
  endclass
  class R extends P;
    bs_t m_r;
  endclass
endpackage
package t;
  import up::*;
  function automatic void f(R h);
  endfunction
endpackage
module top;
  import up::*;
  import t::*;
endmodule
