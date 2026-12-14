package pk;
  typedef enum logic [1:0] { IDLE, BUSY, DONE } st_e;
  typedef st_e [0:1][0:2] map_t;
  typedef struct packed { logic [2:0] id; map_t M; } cfg_t;
endpackage
module dut import pk::*; (output logic [11:0] o);
  localparam cfg_t L = '{id: 3'd1, M: '{'{IDLE, BUSY, DONE}, '{default: DONE}}};
  assign o = L.M;
endmodule
