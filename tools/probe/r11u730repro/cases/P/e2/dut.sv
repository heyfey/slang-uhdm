package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } unit_type_t;
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
  parameter s_t P = '{PARALLEL, 2'd0};
endpackage
module dut(output logic [3:0] o);
  assign o = pack::P;
endmodule
