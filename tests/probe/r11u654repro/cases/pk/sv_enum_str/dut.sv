module top;
  typedef enum {ON, OFF} switch_e;
  typedef struct {switch_e sw; string b;} pair_t;
  pair_t v = '{OFF, "5"};
endmodule
