package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } e_t;
  typedef e_t [0:4] f_t;
  typedef struct packed { f_t U; logic [1:0] V; } s_t;
  localparam s_t D = '{ U: '{PARALLEL, DISABLED, DISABLED, DISABLED, PARALLEL}, V: 2'd3 };
endpackage
module dut(output logic [9:0] o);
  import pack::*;
  assign o = D.U;
endmodule
