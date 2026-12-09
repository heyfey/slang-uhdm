module top;
  typedef enum {ON, OFF} switch_e;
  typedef struct {switch_e sw; string s;} pair_t;
  pair_t va[int] = '{10:'{sw:OFF, s:"a"}, 20:'{sw:ON, s:"b"}};
endmodule
