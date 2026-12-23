typedef struct packed { logic a; logic b; } s_t;
module m(input s_t x, logic y, output o);
  assign o = x.a & y;
endmodule
