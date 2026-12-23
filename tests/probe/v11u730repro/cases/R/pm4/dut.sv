package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } e_t;
  typedef e_t [0:2][0:1][0:1] f_t;
endpackage
module dut import pack::*; (output f_t o);
  assign o = '0;
endmodule
