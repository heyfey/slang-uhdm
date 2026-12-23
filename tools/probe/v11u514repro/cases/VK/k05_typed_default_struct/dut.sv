typedef struct packed { logic a; } s_t;
module m #(type T = s_t) (output T o);
  assign o = '0;
endmodule
module top;
  s_t x;
  m u(x);
endmodule
