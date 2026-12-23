module top;
  typedef struct { logic [0:0] k; logic [0:0] data; } op_t;
  typedef op_t op2_t;
  op2_t acc;
  int x;
  assign x = int'(acc.data);
endmodule
