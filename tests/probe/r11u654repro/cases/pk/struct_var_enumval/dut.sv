module top;
  typedef enum {ON = 5, OFF = 7} switch_e;
  typedef struct {switch_e sw; string s;} pair_t;
  pair_t v = '{OFF, "switch10"};
endmodule
