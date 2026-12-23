module top;
  typedef struct { int k; logic [7:0] data; int z; } op_t;
  typedef op_t op2_t;
  op2_t acc;
  int x;
  assign x = int'(acc.data);
endmodule
