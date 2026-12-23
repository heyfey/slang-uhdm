package p;
  typedef struct packed { logic a; logic [7:0] b; } r_t;
  typedef struct packed { logic [3:0] x; r_t r; } s_t;
  typedef struct packed { logic [3:0] x; logic [8:0] r; } f_t;
  parameter s_t P [2] = '{'{x: 4'h1, r: '{a: 1'b1, b: 8'h2}}, '{x: 4'h3, r: '{a: 1'b0, b: 8'h4}}};
endpackage
module dut import p::*; (output logic [3:0] o);
  assign o = P[0].x;
endmodule
