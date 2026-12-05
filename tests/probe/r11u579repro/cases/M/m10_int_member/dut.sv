package pk;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
endpackage
module dut import pk::*; #(parameter cfg_t P = '{XLEN: 64, VLEN: 32}) (output logic [3:0] o);
  assign o = P.XLEN[7:4];
endmodule
