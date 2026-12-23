module top;
  typedef enum logic [1:0] {ON = 2'b01, OFF = 2'b10} switch_e;
  typedef struct {switch_e sw; int d;} pair_t;
  pair_t v = '{OFF, 1};
endmodule
