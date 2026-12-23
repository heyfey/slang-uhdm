package pa;
  parameter int K = 1;
  parameter int M = 2;
endpackage
package pc;
  import pa::*;
  export pa::K;
endpackage
module l1 import pc::*; (output int o);
  assign o = K;
endmodule
module l2(output int o);
  import pc::*;
  assign o = K;
endmodule
module dut(output int o, p);
  l1 u0(o);
  l2 u1(p);
endmodule
