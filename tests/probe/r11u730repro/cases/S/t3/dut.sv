package pack;
  typedef enum logic [1:0] { A, B } e_t;
  typedef struct packed { e_t U; } s_t;
endpackage
module dut(output logic [1:0] o);
  import pack::*;
  localparam s_t P = '0;
  assign o = P;
endmodule
