package p;
  typedef struct packed { logic a; logic [7:0] b; } r_t;
  typedef struct packed { logic [3:0] x; r_t r; } s_t;
  typedef struct packed { logic [3:0] x; logic [8:0] r; } f_t;
  parameter s_t P = '{x: 4'h1, r: '{a: 1'b1, b: 8'h2}};
endpackage
module c import p::*; (output logic [3:0] o);
  assign o = P.x;
endmodule
module dut (output logic [3:0] o1, o2);
  c u1 (.o(o1));
  c u2 (.o(o2));
endmodule
