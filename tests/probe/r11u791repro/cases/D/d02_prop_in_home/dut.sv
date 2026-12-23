// the package typedef types a class PROPERTY in its home package (pair of d01, where it types a formal)
package up;
  typedef bit signed [7:0] bs_t;
  class P;
    bs_t m_bits;
  endclass
  function automatic void f(P h);
  endfunction
endpackage
package t;
  import up::*;
endpackage
module top;
  import up::*;
  import t::*;
endmodule
