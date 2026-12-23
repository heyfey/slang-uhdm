package pb;
  parameter int N = 3;
  parameter int K = 4;
endpackage
package pc;
  import pb::N;
  export pb::N;
endpackage
program prg(output int o);
  import pc::N;
  initial o = N;
endprogram
module dut(output int o);
  prg p(o);
endmodule
