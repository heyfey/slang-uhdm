package pack;
  typedef enum logic [1:0] { A, B } e_t;
  typedef e_t [0:4] f_t;
endpackage
module dut(output logic [9:0] o);
  import pack::*;
  f_t x;
  assign o = x;
endmodule
