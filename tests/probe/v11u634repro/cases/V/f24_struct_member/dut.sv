module top(output logic o);
  typedef logic [8-1:0] td_t;
  typedef struct packed { td_t [1:0] m; } s_t;
  s_t sv;
  assign sv = '0;
  assign o = sv.m[0][0];
endmodule
