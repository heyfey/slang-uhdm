package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } e_t;
  typedef e_t [0:4] f_t;
  typedef struct packed { f_t U; } s_t;
endpackage
module dut(output logic [9:0] o);
  import pack::*;
  localparam s_t D = '{ U: '{PARALLEL, DISABLED, DISABLED, DISABLED, PARALLEL} };
  assign o = D.U;
endmodule
