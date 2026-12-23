module top;
  typedef enum {ON, OFF} switch_e;
  typedef struct {switch_e sw; string s;} pair_t;
  switch_e w;
  pair_t v = '{w, "switch10"};
endmodule
