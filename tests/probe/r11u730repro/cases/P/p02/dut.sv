package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } e_t;
  typedef struct packed { e_t a; e_t b; } s_t;
endpackage
module dut(output logic [3:0] o);
  import pack::*;
  localparam s_t P = '{PARALLEL, DISABLED};
  assign o = '0;
endmodule
