package pack;
  typedef enum logic [1:0] { A, B } e_t;
  typedef e_t [0:2][0:4][0:1] f_t;
endpackage
module dut(output logic [59:0] o);
  import pack::*;
  f_t x;
  assign o = x;
endmodule
