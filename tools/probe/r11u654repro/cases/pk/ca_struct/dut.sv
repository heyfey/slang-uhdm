module top(output int o);
  typedef enum {ON, OFF} switch_e;
  typedef struct packed {switch_e sw; int s;} pair_t;
  pair_t v;
  assign v = '{OFF, 5};
  assign o = v.s;
endmodule
