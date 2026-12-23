package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } e_t;
  typedef e_t [0:1] r_t;
  typedef struct packed { r_t a; } s_t;
  localparam s_t P = '{a: '{default: PARALLEL}};
endpackage
module sub(output logic [3:0] o);
  import pack::*;
  localparam s_t Q = P;
  assign o = Q.a;
endmodule
module dut(output logic [3:0] o1, o2);
  sub u1(.o(o1));
  sub u2(.o(o2));
endmodule
