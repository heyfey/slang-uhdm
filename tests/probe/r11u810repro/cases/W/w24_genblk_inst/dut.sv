package pa;
  parameter int K = 1;
  parameter int M = 2;
endpackage
package pc;
  import pa::*;
  export pa::K;
endpackage
module leaf import pc::*; (output int o);
  assign o = K;
endmodule
module dut(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    leaf u(.o(o[i]));
  end
endmodule
