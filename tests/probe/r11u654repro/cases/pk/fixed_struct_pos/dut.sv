module top;
  typedef enum {ON, OFF} switch_e;
  typedef struct {switch_e sw; string s;} pair_t;
  pair_t va[2] = '{'{OFF, "switch10"}, '{ON, "switch20"}};
endmodule
