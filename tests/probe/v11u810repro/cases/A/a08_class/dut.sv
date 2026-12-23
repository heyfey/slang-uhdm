package pa;
  parameter int K = 1;
  class C;
    int v = K;
  endclass
endpackage
package pc;
  import pa::*;
  export pa::C;
endpackage
module dut import pc::*; (output int o);
  C c;
  assign o = 1;
endmodule
