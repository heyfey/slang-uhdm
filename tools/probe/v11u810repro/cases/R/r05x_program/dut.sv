package pa;
  parameter int K = 1;
  parameter int M = 2;
endpackage
package pc;
  import pa::*;
  export pa::K;
endpackage
program prg import pc::*; (output int o);
  import pc::*;
  initial o = 1;
endprogram
module dut(output int o);
  prg p(o);
endmodule
