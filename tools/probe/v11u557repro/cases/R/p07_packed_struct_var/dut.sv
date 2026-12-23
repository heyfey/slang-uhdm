module top;
  typedef struct packed { logic [3:0] a, b; } S;
  S s = '{2{4'd3}};
endmodule
