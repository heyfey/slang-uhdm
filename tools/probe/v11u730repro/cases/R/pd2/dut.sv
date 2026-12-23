package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } e_t;
  typedef e_t [0:2] r_t;
endpackage
module dut import pack::*; (output logic [5:0] o);
  localparam r_t P = '{default: PARALLEL};
  assign o = '0;
endmodule
