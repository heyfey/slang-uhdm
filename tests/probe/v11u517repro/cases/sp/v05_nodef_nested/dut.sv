package cfg;
  typedef struct packed { int A; } in_t;
  typedef struct packed { in_t I; int XLEN; } cfg_t;
endpackage
module leaf import cfg::*; #(parameter cfg_t P) (output logic [P.XLEN-1:0] q);
  assign q = '1;
endmodule
module dut import cfg::*; (output logic [63:0] q);
  localparam cfg_t P = '{I: '{A: 3}, XLEN: 64};
  leaf #(P) u (.q(q));
endmodule
