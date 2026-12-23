module m (input [1:0] i, output o);
  assign o = i[0];
endmodule
module top(input a, input b, input [3:0] c, output o);
  typedef struct packed { logic f; } s_t;
  s_t s;
  assign s.f = a;
  m u({s.f, b}, o);
endmodule
