package cp;
  typedef struct packed { int unsigned a; int unsigned w; } cfg_t;
  localparam cfg_t Cfg = '{a: 1, w: 6};
endpackage
module dut #(parameter cp::cfg_t K = cp::Cfg) (output logic [31:0] o);
  typedef logic [K.w-1:0] t_t;
  typedef struct packed { t_t a; logic b; } s_t;
  s_t x;
  assign o = x;
endmodule
