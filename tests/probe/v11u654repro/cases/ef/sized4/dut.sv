module top;
  typedef enum logic [3:0] {RED = 4'd3, GREEN} color_t;
  color_t pal[2] = '{GREEN, RED};
endmodule
