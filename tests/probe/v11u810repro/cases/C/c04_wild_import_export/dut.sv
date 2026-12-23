package pa;
  parameter int K = 1;
  parameter int M = 2;
endpackage
package pc;
  import pa::*;
  import pa::K;
  export pa::K;
endpackage
module dut import pc::*; (output int o);
  assign o = K;
endmodule
