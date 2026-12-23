package pa;
  typedef logic [3:0] t_t;
  localparam t_t K = 4'd9;
endpackage
package pc;
  import pa::*;
  export pa::t_t;
endpackage
module dut import pc::*; (output int o);
  assign o = 1;
endmodule
