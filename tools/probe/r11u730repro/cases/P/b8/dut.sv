package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } unit_type_t;
  typedef struct packed { unit_type_t a; unit_type_t b; } s_t;
  localparam unit_type_t Q = PARALLEL;
  localparam s_t P = '{Q, DISABLED};
endpackage
module dut(output logic [3:0] o);
  assign o = pack::P;
endmodule
