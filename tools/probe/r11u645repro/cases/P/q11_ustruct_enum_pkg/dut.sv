package p;
  typedef enum {ON, OFF} switch_e;
endpackage
module top;
  typedef struct {p::switch_e sw; int d;} pair_t;
  pair_t v = '{p::OFF, 1};
endmodule
