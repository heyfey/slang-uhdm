typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
module top(output s_t o);
  parameter P = 4'b1x0x;
  assign o = P;
endmodule
