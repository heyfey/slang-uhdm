// reduction of uvm_param_vif_config_db's stage-one residue: r01 with the importer using the class
package up;
  typedef bit signed [7:0] bs_t;
  class P;
    bs_t m_bits;
  endclass
endpackage
package t;
  import up::*;
  class Q;
    P p;
    function void f();
      p = new;
      p.m_bits = 1;
    endfunction
  endclass
endpackage
module top;
  import up::*;
  import t::*;
endmodule
