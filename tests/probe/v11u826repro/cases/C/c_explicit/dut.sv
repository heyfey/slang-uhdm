package c_pkg;
  typedef logic [3:0] c_t;
  typedef struct packed { logic v; c_t c; } s_t;
  parameter s_t P = '{v: 1'b1, c: 4'h3};
endpackage
module top import c_pkg::P; (output logic o);
  assign o = P.v;
endmodule
