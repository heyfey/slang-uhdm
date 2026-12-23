package pa;
  parameter int K = 1;
  parameter int M = 2;
endpackage
package pc;
  import pa::*;
  export pa::K;
endpackage
module dut(output int o);
  if (1) begin : g
    import pc::*;
    assign o = K;
  end
endmodule
