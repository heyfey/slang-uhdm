module top;
  typedef enum {ON, OFF} switch_e;
  typedef struct {switch_e sw; string s;} pair_t;
  if (1) begin : g
    pair_t v = '{OFF, "switch10"};
  end
endmodule
