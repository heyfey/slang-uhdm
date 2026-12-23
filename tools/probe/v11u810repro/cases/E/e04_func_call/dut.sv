package pa;
  parameter int K = 1;
  parameter int M = 2;
  function automatic int f(int x); return x + K; endfunction
endpackage
package pc;
  import pa::*;
  export pa::K;
  export pa::f;
endpackage
module dut import pc::*; (output int o);
  assign o = f(1);
endmodule
