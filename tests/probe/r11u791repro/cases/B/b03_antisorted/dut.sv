// a class property typed by a package typedef; two importing packages anti-sorted by name, the first holds the formal
package up;
  typedef bit signed [7:0] bs_t;
  class P;
    bs_t m_bits;
  endclass
endpackage
package zz;
  import up::*;
  function automatic void f(P h);
  endfunction
endpackage
package aa;
  import up::*;
endpackage
module top;
  import up::*;
  import zz::*;
  import aa::*;
endmodule
