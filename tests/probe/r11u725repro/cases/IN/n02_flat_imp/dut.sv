package p;
  typedef struct packed { logic a; logic [7:0] b; } r_t;
  typedef struct packed { logic [3:0] x; r_t r; } s_t;
  typedef struct packed { logic [3:0] x; logic [8:0] r; } f_t;
  parameter f_t P = '{x: 4'h1, r: 9'h102};
endpackage
module dut import p::*; (output logic [3:0] o);
  assign o = P.x;
endmodule
