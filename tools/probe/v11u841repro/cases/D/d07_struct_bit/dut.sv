module top(o);
  output o;
  typedef struct packed {bit f;} s_t;
  s_t o;
  assign o = 1'b0;
endmodule
