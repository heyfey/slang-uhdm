package pa;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  parameter int K = 1;
endpackage
package pc;
  import pa::*;
  export pa::E1;
endpackage
module dut import pc::*; (output int o);
  assign o = E1;
endmodule
