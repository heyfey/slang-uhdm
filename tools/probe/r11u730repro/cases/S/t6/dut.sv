package pack;
  typedef enum logic [1:0] { A, B } e_t;
  typedef e_t [0:1] f_t;
  typedef struct packed { f_t U; } s_t;
  localparam s_t D = '0;
endpackage
module dut(output logic [3:0] o);
  import pack::*;
  assign o = D;
endmodule
