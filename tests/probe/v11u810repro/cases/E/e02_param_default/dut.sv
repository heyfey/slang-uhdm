package pa;
  parameter int K = 1;
  parameter int M = 2;
endpackage
package pc;
  import pa::*;
  export pa::K;
endpackage
module dut import pc::*; #(parameter int R = K) (output int o);
  assign o = R;
endmodule
