package p;
  typedef enum {ON, OFF} switch_e;
endpackage
module top;
  typedef struct {p::switch_e sw; string s;} pair_t;
  pair_t v = '{p::OFF, "switch10"};
endmodule
