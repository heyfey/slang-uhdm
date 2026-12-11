module top;
  typedef struct { int k; int data; int unsigned u; } op_t;
  typedef op_t op2_t;
  op2_t acc;
  int x;
  assign x = int'(acc.data);
endmodule
