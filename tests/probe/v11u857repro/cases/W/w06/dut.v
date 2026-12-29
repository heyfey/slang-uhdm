module top(input a, output [3:0] z);
  typedef struct packed { logic [3:0] m; } s_t;
  s_t v;
  assign v.m = {4{a}};
  assign z = v.m;
endmodule
