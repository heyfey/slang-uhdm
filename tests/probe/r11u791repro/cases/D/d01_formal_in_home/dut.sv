// the package typedef types a FORMAL of a function in its home package (pair of d02, where it types a class property)
package up;
  typedef bit signed [7:0] bs_t;
  class P;
  endclass
  function automatic void f(P h, bs_t m_bits);
  endfunction
endpackage
package t;
  import up::*;
endpackage
module top;
  import up::*;
  import t::*;
endmodule
