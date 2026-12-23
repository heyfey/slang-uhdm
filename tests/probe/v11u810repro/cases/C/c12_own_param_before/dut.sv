package pa;
  parameter int K = 1;
  parameter int M = 2;
endpackage
package pc;
  parameter int P = 7;
  import pa::*;
  export pa::K;
endpackage
module dut import pc::*; (output int o);
  assign o = K;
endmodule
