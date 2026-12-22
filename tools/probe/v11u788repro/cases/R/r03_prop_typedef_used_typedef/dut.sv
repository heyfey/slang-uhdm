// reduction of uvm_param_vif_config_db's stage-one residue: the importer declares a variable of the typedef
package up;
  typedef bit signed [7:0] bs_t;
  class P;
    bs_t m_bits;
  endclass
endpackage
package t;
  import up::*;
  bs_t v;
endpackage
module top;
  import up::*;
  import t::*;
endmodule
