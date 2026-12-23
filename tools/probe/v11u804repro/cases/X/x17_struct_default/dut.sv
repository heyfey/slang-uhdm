module top;
  typedef struct { logic [15:0] a; } s_t;
  localparam s_t S = '{a: 8'd3 << 4};
endmodule
