package cfg;
  typedef struct packed { int SIZE; int XLEN; } cfg_t;
endpackage
module leaf import cfg::*; #(parameter cfg_t P = '{SIZE: 1, XLEN: 1}) (output logic [P.XLEN-1:0] q);
  assign q = '1;
endmodule
module dut import cfg::*; (output logic [63:0] q);
  localparam int SIZE = 8;
  localparam int XLEN = 64;
  localparam cfg_t P = '{SIZE: SIZE, XLEN: XLEN};
  leaf #(P) u (.q(q));
endmodule
