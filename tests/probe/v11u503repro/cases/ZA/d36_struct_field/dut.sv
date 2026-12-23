module top(output logic [7:0] o);
  typedef struct packed { logic [7:0] a; } s_t;
  parameter s_t P = '{a: 4'bx1};
  assign o = P.a;
endmodule
