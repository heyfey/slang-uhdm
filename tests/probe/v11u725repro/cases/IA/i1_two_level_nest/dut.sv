package p;
  typedef struct packed { logic a; logic [3:0] b; } q_t;
  typedef struct packed { logic [1:0] c; q_t q; } r_t;
  typedef struct packed { logic [3:0] x; r_t r; } s_t;
  parameter s_t P = '{x: 4'h1, r: '{c: 2'h2, q: '{a: 1'b1, b: 4'h3}}};
endpackage
module dut import p::*; (output logic [3:0] o);
  assign o = P.x;
endmodule
