package pack;
  typedef enum logic [1:0] { A, B } e_t;
  typedef e_t [4:0][1:0][0:2] f_t;
  typedef struct packed { f_t u; logic v; } s_t;
endpackage
module dut(output logic [60:0] o);
  import pack::*;
  s_t x;
  assign o = x;
endmodule
