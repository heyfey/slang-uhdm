package pack;
  localparam int N = 2;
  typedef enum logic [1:0] { A, B } e_t;
  typedef e_t [0:4][0:N-1] f_t;
endpackage
module dut(output logic [19:0] o);
  import pack::*;
  f_t x;
  assign o = x;
endmodule
