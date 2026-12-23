package pa;
  parameter int K = 1;
  parameter int M = 2;
endpackage
package pc;
  export pa::K;
  import pa::*;
endpackage
module dut(output int o);
  assign o = pc::K;
endmodule
