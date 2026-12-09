class C;
  typedef logic [3:0] t;
endclass
module top(output logic [15:0] o);
  typedef struct packed { C::t [3:0] m; } s_t;
  s_t s;
  assign o = s;
endmodule
