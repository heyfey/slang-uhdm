package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } e_t;
  typedef e_t [0:2] r_t;
  localparam r_t U = '{0: PARALLEL, default: DISABLED};
endpackage
module dut(output logic [5:0] o);
  import pack::*;
  assign o = U;
endmodule
