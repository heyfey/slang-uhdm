int RED;
module top(output int o);
  typedef enum {RED, GREEN} col_t;
  col_t c = GREEN;
  initial o = int'(c);
endmodule
