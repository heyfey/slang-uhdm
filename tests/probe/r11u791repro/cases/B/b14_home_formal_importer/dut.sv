// a class property typed by a package typedef; the home holds a function with a formal of the class; an importing package exists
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
