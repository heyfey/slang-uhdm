// v11u791 grid G: q03_type_param_default
package up;
  typedef bit signed [7:0] bs_t;
  class P #(type TT = bs_t);
    TT m_bits;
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
