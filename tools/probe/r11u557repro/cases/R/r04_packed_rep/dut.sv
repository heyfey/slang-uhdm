// § repStructPatRebuild557: a packed struct net initializer
module top;
  typedef struct packed { logic [3:0] a, b; } ab_t;
  ab_t s = '{2{4'h3}};
endmodule
