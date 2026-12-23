// a class property typed by a package typedef; two importing packages, the second holds a function with a formal of the class
package up;
  typedef bit signed [7:0] bs_t;
  class P;
    bs_t m_bits;
  endclass
endpackage
package t;
  import up::*;
endpackage
package u;
  import up::*;
  function automatic void f(P h);
  endfunction
endpackage
module top;
  import up::*;
  import t::*;
  import u::*;
endmodule
