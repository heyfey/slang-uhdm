package pa;
  parameter int K = 1;
  nettype logic [3:0] n_t;
endpackage
package pc;
  import pa::*;
  export pa::n_t;
endpackage
module dut import pc::*; (output int o);
  assign o = 1;
endmodule
