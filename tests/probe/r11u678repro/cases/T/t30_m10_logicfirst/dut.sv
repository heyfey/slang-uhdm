module top;
  typedef struct { logic [7:0] k; int data; } op_t;
  typedef op_t op2_t;
  op2_t acc;
  int x;
  assign x = int'(acc.data);
endmodule
