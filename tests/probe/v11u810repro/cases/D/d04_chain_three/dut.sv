package pa;
  parameter int K = 1;
endpackage
package pb;
  import pa::*;
  export pa::K;
endpackage
package pc;
  import pb::*;
  export pb::K;
endpackage
package pd;
  import pc::*;
  export pc::K;
endpackage
module dut import pd::*; (output int o);
  assign o = K;
endmodule
