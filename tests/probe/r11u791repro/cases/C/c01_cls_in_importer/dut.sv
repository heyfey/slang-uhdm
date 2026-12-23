// the class stands in the importing package; its property is typed by the home package's typedef
package up;
  typedef bit signed [7:0] bs_t;
endpackage
package t;
  import up::*;
  class P;
    bs_t m_bits;
  endclass
  function automatic void f(P h);
  endfunction
endpackage
module top;
  import up::*;
  import t::*;
endmodule
