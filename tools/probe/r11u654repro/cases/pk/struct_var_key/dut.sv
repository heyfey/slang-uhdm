module top;
  typedef enum {ON, OFF} switch_e;
  typedef struct {switch_e sw; string s;} pair_t;
  pair_t v = '{sw: OFF, s: "switch10"};
endmodule
