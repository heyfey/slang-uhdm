typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
module top #(parameter logic [7:0] A = '0, parameter s_t S = '{a: A, b: A}) (output s_t o);
  assign o = S;
endmodule
