// a class property typed by a package typedef; no importing package; the home holds a function with a formal of the class
package up;
  typedef bit signed [7:0] bs_t;
  class P;
    bs_t m_bits;
  endclass
  function automatic void f(P h);
  endfunction
endpackage
module top;
  import up::*;
endmodule
