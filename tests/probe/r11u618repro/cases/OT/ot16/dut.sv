module top(output real o);
  typedef struct packed { logic [3:0] a; } s_t;
  parameter s_t p = 10/0;
  assign o = p;
endmodule
