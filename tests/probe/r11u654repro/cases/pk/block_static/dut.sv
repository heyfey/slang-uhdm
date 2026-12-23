module top;
  typedef enum {ON, OFF} switch_e;
  typedef struct {switch_e sw; string s;} pair_t;
  initial begin
    static pair_t v = '{OFF, "switch10"};
  end
endmodule
