module top;
  typedef enum logic [1:0] {ON, OFF} switch_e;
  typedef struct packed {switch_e sw; logic [7:0] b;} pair_t;
  pair_t v = '{OFF, 8'd3};
endmodule
