package pb;
  parameter int N = 3;
  parameter int K = 4;
endpackage
package pc;
  import pb::N;
  export pb::N;
endpackage
import pc::N;
module dut(output int o);
  assign o = N;
endmodule
