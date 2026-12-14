package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } unit_type_t;
  typedef struct packed { unit_type_t a; unit_type_t b; } s_t;
  localparam s_t P = '{PARALLEL, DISABLED};
endpackage
module dut(output logic [3:0] o);
  assign o = pack::P;
endmodule
