package cfg;
  typedef struct packed { int NE; logic [63:0] BIAS; } cfg_t;
endpackage
module leaf import cfg::*; #(parameter cfg_t P) (output logic [10:0] e);
  assign e = P.BIAS[P.NE-1:0];
endmodule
module dut (output logic [10:0] e);
  localparam cfg::cfg_t P = '{NE: 11, BIAS: 64'd1023};
  leaf #(P) u (.e(e));
endmodule
