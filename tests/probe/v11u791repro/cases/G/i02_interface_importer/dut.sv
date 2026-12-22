// v11u791 grid G: i02_interface_importer
package up;
  typedef bit signed [7:0] bs_t;
  class P;
    bs_t m_bits;
  endclass
endpackage
package t;
  import up::*;
  function automatic void f(P h);
  endfunction
endpackage
interface ifc;
  import up::*;
  P h;
endinterface
module top;
  import up::*;
  import t::*;
  ifc u_ifc();
endmodule
