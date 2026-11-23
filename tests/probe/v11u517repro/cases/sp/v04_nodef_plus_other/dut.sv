package cfg;
  typedef struct packed { int SIZE; int XLEN; } cfg_t;
endpackage
module leaf import cfg::*; #(parameter int W = 1, parameter cfg_t P) (output logic [P.XLEN-1:0] q);
  assign q = '1;
endmodule
module dut import cfg::*; (output logic [63:0] q);
  localparam cfg_t P = '{SIZE: 8, XLEN: 64};
  leaf #(.W(2), .P(P)) u (.q(q));
endmodule
