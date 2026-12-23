package pa;
  parameter int K = 1;
  parameter int M = 2;
endpackage
package pc;
  import pa::*;
  export pa::K;
endpackage
module leaf import pc::*; (output int o);
  assign o = K;
endmodule
module dut(output int o, p);
  leaf u0(o);
  leaf u1(p);
endmodule
