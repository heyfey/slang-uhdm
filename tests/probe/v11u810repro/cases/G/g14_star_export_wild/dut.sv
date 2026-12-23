package pb;
  parameter int N = 3;
  parameter int K = 4;
endpackage
package pc;
  import pb::*;
  export pb::*;
  parameter int P = N;
endpackage
module dut(output int o);
  import pc::N;
  assign o = N;
endmodule
