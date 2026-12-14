package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } e_t;
  typedef struct packed { e_t a; e_t b; } s_t;
  localparam s_t P = '{PARALLEL, DISABLED};
endpackage
module sub import pack::*; (output logic [1:0] o);
  assign o = P.b;
endmodule
module dut (output logic [1:0] o [3]);
  sub u0 (.o(o[0])); sub u1 (.o(o[1])); sub u2 (.o(o[2]));
endmodule
