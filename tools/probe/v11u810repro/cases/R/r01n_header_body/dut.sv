package pa;
  parameter int K = 1;
  parameter int M = 2;
endpackage
package pc;
  import pa::*;
endpackage
module dut import pc::*; (output int o);
  import pc::*;
  assign o = 1;
endmodule
