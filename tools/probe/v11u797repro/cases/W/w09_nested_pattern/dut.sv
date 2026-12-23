// v11u797: the member-width cast stands in a NESTED pattern, read two levels deep
package cfg_pkg;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd8, VLEN: 32'd8};
endpackage
module dut #(parameter cfg_pkg::cfg_t Cfg = cfg_pkg::DefaultCfg) (output logic [7:0] b_o);
  typedef struct packed { logic [7:0] x; logic [7:0] y; } in_t;
  typedef struct packed { in_t in; logic [3:0] t; } it_t;
  localparam it_t I = '{in: '{x: Cfg.XLEN'(1), y: Cfg.XLEN'(2)}, t: 4'd1};
  assign b_o = I.in.y;
endmodule
