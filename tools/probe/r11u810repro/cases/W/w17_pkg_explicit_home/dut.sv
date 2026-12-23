package pb;
  parameter int N = 3;
  parameter int K = 4;
endpackage
package pc;
  import pb::N;
  export pb::N;
endpackage
package pd;
  import pb::N;
  parameter int R = N;
endpackage
module dut(output int o);
  assign o = pd::R;
endmodule
