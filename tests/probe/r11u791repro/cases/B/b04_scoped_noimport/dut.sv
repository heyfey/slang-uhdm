// a class property typed by a package typedef; a package names the class by scope without importing the home
package up;
  typedef bit signed [7:0] bs_t;
  class P;
    bs_t m_bits;
  endclass
endpackage
package t;
  function automatic void f(up::P h);
  endfunction
endpackage
module top;
  import up::*;
  import t::*;
endmodule
