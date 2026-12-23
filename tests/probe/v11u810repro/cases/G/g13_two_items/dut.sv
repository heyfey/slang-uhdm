package pb;
  parameter int N = 3;
  parameter int K = 4;
endpackage
package pc;
  import pb::N;
  import pb::K;
  export pb::N;
  export pb::K;
endpackage
module dut(output int o);
  import pc::N;
  import pb::K;
  assign o = N + K;
endmodule
