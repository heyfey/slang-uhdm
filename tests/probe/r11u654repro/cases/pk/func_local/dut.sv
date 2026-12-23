module top;
  typedef enum {ON, OFF} switch_e;
  typedef struct {switch_e sw; string s;} pair_t;
  function automatic pair_t f();
    pair_t v = '{OFF, "switch10"};
    return v;
  endfunction
endmodule
