package pk;
  typedef struct packed { int unsigned XLEN; } cfg_t;
endpackage
module dut import pk::*; #(parameter cfg_t P = '{XLEN: 64}) (output logic o);
  assign o = P.XLEN[6];
endmodule
