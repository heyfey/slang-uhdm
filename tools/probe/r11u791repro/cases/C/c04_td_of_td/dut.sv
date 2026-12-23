// the importing package declares a typedef of the home's typedef; a class there has a property of it
package up;
  typedef bit signed [7:0] bs_t;
endpackage
package t;
  import up::*;
  typedef bs_t cs_t;
  class P;
    cs_t m_bits;
  endclass
  function automatic void f(P h);
  endfunction
endpackage
module top;
  import up::*;
  import t::*;
endmodule
