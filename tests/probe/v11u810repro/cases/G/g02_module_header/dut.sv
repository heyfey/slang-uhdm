package pb;
  parameter int N = 3;
  parameter int K = 4;
endpackage
package pc;
  import pb::N;
  export pb::N;
endpackage
module dut import pc::N; (output int o);
  assign o = N;
endmodule
