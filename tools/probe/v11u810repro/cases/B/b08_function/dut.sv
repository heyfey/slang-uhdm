package pa;
  parameter int K = 1;
  parameter int M = 2;
endpackage
package pc;
  import pa::*;
  export pa::K;
endpackage
module dut(output int o);
  function automatic int f();
    import pc::*;
    return K;
  endfunction
  assign o = f();
endmodule
