package cfg;
  typedef struct packed { int SIZE; int XLEN; } cfg_t;
endpackage
module leaf import cfg::*; #(parameter cfg_t P = '{SIZE: 1, XLEN: 1}) (output logic [P.XLEN-1:0] q);
  assign q = '1;
endmodule
module dut import cfg::*; (output logic [63:0] q, output logic r);
  localparam cfg_t A = '{SIZE: 8, XLEN: 64};
  leaf #(A) u (.q(q));
  leaf v (.q(r));
endmodule
