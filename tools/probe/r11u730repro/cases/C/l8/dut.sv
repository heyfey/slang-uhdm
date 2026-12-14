package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } e_t;
  typedef e_t [0:2][0:1] f_t;
  typedef struct packed { f_t U; } s_t;
  localparam s_t D = '{ U: '{'{default: PARALLEL}, '{default: DISABLED}, '{default: PARALLEL}} };
endpackage
module dut(output logic [1:0] o);
  import pack::*;
  assign o = D.U[1][0];
endmodule
