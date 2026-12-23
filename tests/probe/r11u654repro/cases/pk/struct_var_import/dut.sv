package p;
  typedef enum {ON, OFF} switch_e;
endpackage
module top;
  import p::*;
  typedef struct {switch_e sw; string s;} pair_t;
  pair_t v = '{OFF, "switch10"};
endmodule
