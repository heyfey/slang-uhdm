package pa;
  parameter int K = 1;
  parameter int M = 2;
endpackage
package pc;
  import pa::*;
  export pa::K;
endpackage
module dut import pc::*; (output int o);
  localparam int L = K + 1;
  assign o = L;
endmodule
