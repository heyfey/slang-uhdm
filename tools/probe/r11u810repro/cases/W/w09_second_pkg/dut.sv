package pa;
  parameter int K = 1;
  parameter int M = 2;
endpackage
package pc;
  import pa::*;
  export pa::K;
endpackage
package pd;
  import pc::*;
  parameter int R = 3;
endpackage
module dut(output int o);
  assign o = pd::R;
endmodule
