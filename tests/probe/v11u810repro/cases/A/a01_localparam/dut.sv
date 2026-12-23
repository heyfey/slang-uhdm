package pa;
  localparam int K = 1;
  localparam int M = 2;
endpackage
package pc;
  import pa::*;
  export pa::K;
endpackage
module dut import pc::*; (output int o);
  assign o = K;
endmodule
