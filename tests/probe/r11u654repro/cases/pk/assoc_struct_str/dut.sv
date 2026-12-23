module top;
  typedef enum {ON, OFF} switch_e;
  typedef struct {switch_e sw; string s;} pair_t;
  pair_t va[int] = '{10:'{OFF, "abc"}, 20:'{ON, "abcdefghijk"}};
endmodule
