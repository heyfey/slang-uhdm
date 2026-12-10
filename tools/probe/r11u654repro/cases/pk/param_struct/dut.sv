module top;
  typedef enum {ON, OFF} switch_e;
  typedef struct {switch_e sw; string s;} pair_t;
  localparam pair_t P = '{OFF, "switch10"};
endmodule
