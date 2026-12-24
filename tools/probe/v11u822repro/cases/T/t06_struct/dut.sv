package p_pkg;
  parameter int unsigned D = 128;
  typedef struct packed { logic [127:0] a; } s_t;
  parameter s_t P = D'(1'b1) << 7;
endpackage
module top (output logic [31:0] o);
  import p_pkg::*;
  assign o = D;
endmodule
