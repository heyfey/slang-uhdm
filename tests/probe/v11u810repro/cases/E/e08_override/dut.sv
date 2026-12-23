package pa;
  parameter int K = 1;
  parameter int M = 2;
endpackage
package pc;
  import pa::*;
  export pa::K;
endpackage
module leaf import pc::*; #(parameter int R = K) (output int o);
  assign o = R;
endmodule
module dut(output int o, p);
  leaf u0(o);
  leaf #(.R(5)) u1(p);
endmodule
