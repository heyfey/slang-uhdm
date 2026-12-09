module top;
  typedef enum {ON, OFF} switch_e;
  typedef struct {switch_e a; switch_e b;} pair_t;
  pair_t va[int] = '{10:'{OFF, ON}};
endmodule
