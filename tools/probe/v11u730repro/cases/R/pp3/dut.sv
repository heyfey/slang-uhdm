package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } e_t;
  typedef struct packed { e_t a; e_t b; } s_t;
  localparam s_t P = '{e_t'(2'd1), DISABLED};
endpackage
module dut import pack::*; (output logic [3:0] o);
  assign o = '0;
endmodule
