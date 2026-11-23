package cfg;
  typedef struct packed { int SIZE; int XLEN; } cfg_t;
  localparam cfg_t DEF = '{SIZE: 8, XLEN: 64};
endpackage
module leaf import cfg::*; #(parameter cfg_t P) (output logic [P.XLEN-1:0] q);
  assign q = '1;
endmodule
module dut import cfg::*; (output logic [63:0] q);
  leaf #(cfg::DEF) u (.q(q));
endmodule
