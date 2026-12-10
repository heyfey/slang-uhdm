module sub;
  typedef enum {ON, OFF} switch_e;
  typedef struct {switch_e sw; string s;} pair_t;
  pair_t v = '{OFF, "switch10"};
endmodule
module top;
  sub a();
  sub b();
endmodule
