package cfg;
  typedef struct packed { int SIZE; int XLEN; } cfg_t;
endpackage
module leaf import cfg::*; #(parameter cfg_t P) (output logic [P.XLEN-1:0] q);
  assign q = '1;
endmodule
module dut import cfg::*; (output logic [63:0] q, output logic [31:0] r);
  localparam cfg_t A = '{SIZE: 8, XLEN: 64};
  localparam cfg_t B = '{SIZE: 4, XLEN: 32};
  leaf #(A) u (.q(q));
  leaf #(.P(B)) v (.q(r));
endmodule
