package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } e_t;
  typedef e_t [0:2][0:1] f_t;
  typedef struct packed { f_t U; } s_t;
endpackage
module dut(output logic [11:0] o);
  import pack::*;
  localparam s_t D = '{ U: '{'{default: PARALLEL}, '{default: DISABLED}, '{default: PARALLEL}} };
  assign o = D.U;
endmodule
