package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } e_t;
  typedef e_t [0:2][0:1] f_t;
  typedef struct packed { f_t U; logic [3:0] V; } s_t;
  localparam s_t D = '{ U: '{'{default: PARALLEL}, '{default: DISABLED}, '{default: PARALLEL}}, V: 4'h5 };
endpackage
module dut(output logic [11:0] o, output logic [3:0] v);
  import pack::*;
  assign o = D.U;
  assign v = D.V;
endmodule
