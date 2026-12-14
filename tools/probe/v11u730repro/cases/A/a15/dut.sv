package pk;
  typedef enum logic [1:0] { IDLE, BUSY, DONE } st_e;
  typedef st_e [0:1][0:2] map_t;
  typedef struct packed { logic [2:0] id; map_t M; } cfg_t;
  localparam cfg_t CFG = '{id: 3'd5, M: '{'{IDLE, BUSY, DONE}, '{default: BUSY}}};
  localparam cfg_t CFG2 = '{3'd2, '{'{IDLE, BUSY, DONE}, '{default: BUSY}}};
endpackage
module ra import pk::*; (output logic [11:0] o);
  localparam cfg_t L = CFG;
  assign o = L.M;
endmodule
module rb import pk::*; (output logic [11:0] o);
  localparam cfg_t L = CFG;
  assign o = L.M;
endmodule
module dut (output logic [11:0] o, o2, output logic [1:0] o3);
  ra a (.o(o));
  rb b (.o(o2));
  assign o3 = pk::CFG2.M[0][0];
endmodule
