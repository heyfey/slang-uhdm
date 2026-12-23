package pa;
  parameter int K = 1;
  parameter int M = 2;
endpackage
package pc;
  import pa::*;
  export pa::K;
  parameter int P = K + 1;
endpackage
module dut import pc::*; (output int o);
  assign o = K;
endmodule
