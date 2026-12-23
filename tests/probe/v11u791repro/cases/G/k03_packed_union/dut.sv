// v11u791 grid G: k03_packed_union
package up;
  typedef union packed {bit [7:0] a; bit [7:0] b;} bs_t;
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
