module top;
  typedef enum logic [3:0] {ON = 4'h5, OFF = 4'hA} switch_e;
  typedef struct {switch_e sw; string s;} pair_t;
  pair_t v = '{OFF, "switch10"};
endmodule
