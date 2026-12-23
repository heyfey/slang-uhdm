package p;
  typedef enum logic [1:0] { M_OFF = 2'b00, M_TOR = 2'b01 } mode_e;
  typedef struct packed { logic lock; mode_e mode; logic r; } cfg_t;
  parameter cfg_t CfgRst [2] = '{
    '{lock: 1'b0, mode: M_OFF, r: 1'b0},
    '{lock: 1'b0, mode: M_OFF, r: 1'b0}
  };
endpackage
module sub #(parameter p::cfg_t RstCfg [2] = p::CfgRst) (input logic i, output logic [3:0] y);
  assign y = RstCfg[i];
endmodule
module dut #(parameter p::cfg_t RstCfg [2] = p::CfgRst) (input logic i, output logic [3:0] y);
  sub #(.RstCfg(RstCfg)) s(.i(i), .y(y));
endmodule
