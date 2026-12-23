module top;
  typedef enum logic [1:0] {ON, OFF} switch_e;
  typedef struct {switch_e sw; string s;} pair_t;
  pair_t v = '{OFF, "switch10"};
endmodule
