package pk;
  typedef enum logic [1:0] { IDLE, BUSY, DONE } st_e;
  typedef st_e [0:1][0:2] map_t;
  typedef struct packed { logic [2:0] id; map_t M; } cfg_t;
  localparam cfg_t CFG = '{id: 3'd5, M: '{'{IDLE, BUSY, DONE}, '{default: BUSY}}};
  localparam cfg_t CFG2 = '{id: 3'd2, M: '{default: '{default: DONE}}};
endpackage
module dut (output logic [1:0] o);
  localparam pk::cfg_t L = pk::CFG;
  assign o = L.M[1][1];
endmodule
