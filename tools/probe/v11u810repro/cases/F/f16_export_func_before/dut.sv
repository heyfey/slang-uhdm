package pa;
  parameter int K = 1;
  function automatic int g(int x); return x + K; endfunction
endpackage
package pc;
  export pa::g;
  import pa::*;
endpackage
module dut import pc::*; (output int o);
  assign o = g(1);
endmodule
