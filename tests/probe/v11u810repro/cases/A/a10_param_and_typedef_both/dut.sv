package pa;
  typedef logic [3:0] t_t;
  parameter t_t K = 4'd1;
endpackage
package pc;
  import pa::*;
  export pa::t_t;
  export pa::K;
endpackage
module dut import pc::*; (output t_t o);
  assign o = K;
endmodule
