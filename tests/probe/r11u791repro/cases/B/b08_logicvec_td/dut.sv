// a class property typed by a package logic-vector typedef; an importing package holds a function with a formal of the class
package up;
  typedef logic [7:0] bs_t;
  class P;
    bs_t m_bits;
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
