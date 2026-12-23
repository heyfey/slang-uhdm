module top;
  typedef struct { logic [7:0] k; logic [7:0] data; } op_t;
  typedef op_t op2_t;
  op2_t acc;
  logic [7:0] x;
  assign x = acc.data;
endmodule
