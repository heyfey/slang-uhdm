package pa;
  typedef logic [3:0] t_t;
  parameter t_t K = 4'd1;
endpackage
package pc;
  typedef logic [1:0] u_t;
  export pa::K;
  import pa::*;
  typedef logic [2:0] a_t;
endpackage
module dut import pc::*; (output int o);
  assign o = K;
endmodule
