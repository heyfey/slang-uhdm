package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } e_t;
  typedef struct packed { e_t a; e_t b; } s_t;
  localparam s_t P = '{pack::PARALLEL, DISABLED};
endpackage
module dut(output logic [3:0] o);
  assign o = pack::P;
endmodule
