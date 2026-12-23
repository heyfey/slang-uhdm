// v11u791 grid G: p01_rand
package up;
  typedef bit signed [7:0] bs_t;
  class P;
    rand bs_t m_bits;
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
