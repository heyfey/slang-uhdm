module sub #(parameter type T = logic [3:0]) (a);
  input T a;
endmodule
typedef struct packed { logic x; logic [2:0] y; } s_t;
module top;
  s_t [1:0] a;
  sub #(.T(s_t [1:0])) u(.a(a));
endmodule
