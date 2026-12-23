package pa;
  typedef logic [3:0] t_t;
  parameter int M = 2;
endpackage
package pc;
  import pa::*;
  export pa::t_t;
endpackage
module dut import pc::*; (output int o);
  assign o = 1;
endmodule
