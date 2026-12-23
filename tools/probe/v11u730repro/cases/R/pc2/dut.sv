package pk;
  typedef enum logic [1:0] { IDLE, BUSY, DONE } st_e;
  typedef logic [0:1][0:2][1:0] map_t;
  typedef struct packed { map_t M; } cfg_t;
  localparam cfg_t CFG = '{M: '{'{IDLE, BUSY, DONE}, '{default: BUSY}}};
endpackage
module dut import pk::*; (output logic [11:0] o);
  localparam cfg_t L = CFG;
  assign o = L.M;
endmodule
