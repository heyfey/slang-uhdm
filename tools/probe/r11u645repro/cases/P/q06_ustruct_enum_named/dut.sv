module top;
  typedef enum {ON, OFF} switch_e;
  typedef struct {switch_e sw; int d;} pair_t;
  pair_t v = '{sw: OFF, d: 1};
endmodule
