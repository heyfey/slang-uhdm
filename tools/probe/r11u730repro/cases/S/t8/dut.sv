package pack;
  typedef enum logic [1:0] { A, B } e_t;
  typedef struct packed { e_t U; } s_t;
  localparam s_t D = '0;
endpackage
module dut(output logic [1:0] o);
  import pack::*;
  assign o = D;
endmodule
