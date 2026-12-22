// two classes with a property of the same package typedef; an importing package holds formals of both classes
package up;
  typedef bit signed [7:0] bs_t;
  class P;
    bs_t m_bits;
  endclass
  class R;
    bs_t m_bits;
  endclass
endpackage
package t;
  import up::*;
  function automatic void f(P h, R k);
  endfunction
endpackage
module top;
  import up::*;
  import t::*;
endmodule
