module top;
  typedef enum {ON, OFF} switch_e;
  typedef struct {byte b; switch_e sw;} pair_t;
  pair_t v = '{5, OFF};
endmodule
