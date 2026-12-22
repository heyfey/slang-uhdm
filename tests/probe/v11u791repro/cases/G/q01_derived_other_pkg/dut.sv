// v11u791 grid G: q01_derived_other_pkg
package up;
  typedef bit signed [7:0] bs_t;
  class P;
    bs_t m_bits;
  endclass
endpackage
package mid;
  import up::*;
  class Q extends P;
    bs_t m_own;
  endclass
endpackage
package t;
  import up::*;
  import mid::*;
  function automatic void f(Q h);
  endfunction
endpackage
module top;
  import up::*;
  import t::*;
endmodule
