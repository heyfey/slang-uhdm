package pb;
  parameter int N = 3;
endpackage
package pa;
  import pb::*;
  export pb::N;
  parameter int K = 1;
endpackage
package pc;
  export pa::N;
  import pa::*;
endpackage
module dut import pc::*; (output int o);
  assign o = N;
endmodule
