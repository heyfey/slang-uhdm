package cfg;
  typedef struct packed { int NE; logic [63:0] BIAS; } cfg_t;
endpackage
module leaf import cfg::*; #(parameter cfg_t P) (output logic b0);
  assign b0 = P.BIAS[0];
endmodule
module dut (output logic b0);
  localparam logic [63:0] BIAS = 64'd1023;
  localparam cfg::cfg_t P = '{NE: 11, BIAS: BIAS};
  leaf #(P) u (.b0(b0));
endmodule
