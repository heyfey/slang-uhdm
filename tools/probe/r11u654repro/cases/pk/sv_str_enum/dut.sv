module top;
  typedef enum {ON, OFF} switch_e;
  typedef struct {string s; switch_e sw;} pair_t;
  pair_t v = '{"switch10", OFF};
endmodule
