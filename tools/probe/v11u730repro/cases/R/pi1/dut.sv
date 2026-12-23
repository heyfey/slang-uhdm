package pk;
  typedef enum logic [1:0] { IDLE, BUSY, DONE } st_e;
  typedef st_e [0:1][0:2] map_t;
  typedef struct packed { map_t M; } cfg_t;
  localparam logic [5:0] HALF = 6'h15;
  localparam cfg_t CFG = '{M: '{'{IDLE, BUSY, DONE}, '{default: BUSY}}};
endpackage
module dut import pk::*; (output logic [11:0] o);
  assign o = CFG.M;
endmodule
