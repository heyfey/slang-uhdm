module top;
  typedef enum {ON, OFF} switch_e;
  typedef struct {switch_e sw; string s;} pair_t;
  pair_t va[2] = '{0:'{OFF, "switch10"}, 1:'{ON, "switch20"}};
endmodule
