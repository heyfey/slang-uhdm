package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } e_t;
  localparam e_t U [3] = '{default: PARALLEL};
endpackage
module dut(output logic [1:0] o);
  import pack::*;
  assign o = U[2];
endmodule
