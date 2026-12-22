// reduction of uvm_param_vif_config_db's stage-one residue: a class property typed by a
// package typedef; the module imports the home and an importer of it
package up;
  typedef bit signed [7:0] bs_t;
  class P;
    bs_t m_bits;
  endclass
endpackage
package t;
  import up::*;
endpackage
module top;
  import up::*;
  import t::*;
endmodule
