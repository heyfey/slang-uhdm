package cfg;
  typedef struct packed { int SIZE; int XLEN; } cfg_t;
endpackage
module leaf import cfg::*; #(parameter cfg_t P) (output logic [P.XLEN-1:0] q);
  assign q = '1;
endmodule
module mid import cfg::*; #(parameter cfg_t P) (output logic [P.XLEN-1:0] q);
  leaf #(P) u (.q(q));
endmodule
module dut import cfg::*; (output logic [63:0] q);
  localparam cfg_t P = '{SIZE: 8, XLEN: 64};
  mid #(P) m (.q(q));
endmodule
