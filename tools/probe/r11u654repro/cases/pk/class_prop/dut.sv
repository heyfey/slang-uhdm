module top;
  typedef enum {ON, OFF} switch_e;
  typedef struct {switch_e sw; string s;} pair_t;
  class C;
    pair_t v = '{OFF, "switch10"};
  endclass
endmodule
