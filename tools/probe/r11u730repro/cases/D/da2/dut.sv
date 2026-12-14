package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } e_t;
  typedef e_t [0:1] r_t;
  typedef struct packed { r_t a; } s_t;
endpackage
module dut(output logic [3:0] o);
  import pack::*;
  localparam s_t P = '{a: '{default: PARALLEL}};
  assign o = '0;
endmodule
