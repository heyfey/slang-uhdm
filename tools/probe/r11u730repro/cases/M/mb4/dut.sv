package pack;
  typedef struct packed { logic [1:0] a; } e_t;
  typedef e_t [0:4][0:1] f_t;
endpackage
module dut(output logic [19:0] o);
  import pack::*;
  f_t x;
  assign o = x;
endmodule
