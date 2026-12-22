package up;
  typedef bit signed [7:0] bs_t;
  typedef logic [2:0] lv_t;
  typedef enum { RED, GREEN } col_e;
  class P;
    bs_t m_bits;
    static lv_t s_lv;
    col_e m_col;
    function void set(bs_t v);
      m_bits = v;
    endfunction
  endclass
endpackage
package mid;
  import up::*;
  class Q extends P;
    lv_t m_own;
    bs_t m_second;
  endclass
endpackage
package t;
  import mid::*;
  function automatic void f(Q h);
  endfunction
endpackage
package z;
  import up::*;
  function automatic void g(P h, bs_t v);
  endfunction
endpackage
interface ifc;
  import up::*;
  P ph;
endinterface
module top;
  import t::*;
  import z::*;
  ifc u();
endmodule
