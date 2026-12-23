package pack;
  typedef enum logic [1:0] { A, B } e_t;
  typedef e_t [0:4][0:1] f_t;
  typedef struct packed { f_t u; } s_t;
endpackage
module dut(output logic [19:0] o);
  import pack::*;
  s_t x;
  assign o = x.u;
endmodule
