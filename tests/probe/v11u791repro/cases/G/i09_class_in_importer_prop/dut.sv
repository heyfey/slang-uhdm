// v11u791 grid G: i09_class_in_importer_prop
package up;
  typedef bit signed [7:0] bs_t;
  class P;
    bs_t m_bits;
  endclass
endpackage
package t;
  import up::*;
  class K;
    P hp;
  endclass
  function automatic void f(P h);
  endfunction
endpackage
module top;
  import up::*;
  import t::*;
endmodule
