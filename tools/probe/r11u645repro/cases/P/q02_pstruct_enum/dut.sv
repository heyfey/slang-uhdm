module top;
  typedef enum {ON, OFF} switch_e;
  typedef struct packed {switch_e sw; int d;} pair_t;
  pair_t v = '{OFF, 1};
endmodule
