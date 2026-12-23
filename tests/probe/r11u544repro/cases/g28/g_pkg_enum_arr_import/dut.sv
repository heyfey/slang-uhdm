package p;
  typedef enum logic [1:0] {NONE, PAR, MRG} e_t;
  typedef e_t [3:0] a_t;
endpackage
module dut import p::*; (input a_t i, output a_t o);
  assign o = i;
endmodule
