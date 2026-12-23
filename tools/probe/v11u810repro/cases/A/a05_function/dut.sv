package pa;
  parameter int K = 1;
  function automatic int f(int x); return x + K; endfunction
endpackage
package pc;
  import pa::*;
  export pa::f;
endpackage
module dut import pc::*; (output int o);
  assign o = f(2);
endmodule
