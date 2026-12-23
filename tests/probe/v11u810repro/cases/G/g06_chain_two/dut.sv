package pb;
  parameter int N = 3;
  parameter int K = 4;
endpackage
package pc;
  import pb::N;
  export pb::N;
endpackage
package pd;
  import pc::N;
  export pc::N;
endpackage
module dut(output int o);
  import pd::N;
  assign o = N;
endmodule
