package pa;
  parameter int K = 1;
  parameter int M = 2;
endpackage
package pc;
  import pa::*;
endpackage
module dut(output int o);
  import pc::*;
  import pc::*;
  assign o = 1;
endmodule
