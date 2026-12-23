// v11u530 attack PV: an untyped parameter initialised by a 128-bit member read
package pk;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3};
endpackage
typedef struct packed { logic [127:0] w; logic [3:0] n; } s_t;
module sub #(parameter s_t Cfg = '{w: 128'd7, n: 4'h3}, parameter D = Cfg.w) (output logic [127:0] o);
  assign o = D;
endmodule
module top(output logic [127:0] o);
  sub u(.o(o));
endmodule
