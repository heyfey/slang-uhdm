module top;
  typedef enum {ON, OFF} switch_e;
  typedef struct {int sw; string s;} pair_t;
  pair_t v = '{OFF + 1, "switch10"};
endmodule
