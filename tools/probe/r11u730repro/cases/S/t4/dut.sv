package pack;
  typedef logic [1:0] e_t;
  typedef e_t [0:1] f_t;
  typedef struct packed { f_t U; } s_t;
endpackage
module dut(output logic [3:0] o);
  import pack::*;
  localparam s_t P = '0;
  assign o = P;
endmodule
